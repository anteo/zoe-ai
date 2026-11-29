class ReportAgentRunJob < ApplicationJob
  include JobChatSupport

  self.enqueue_after_transaction_commit = false

  limits_concurrency key: ->(run_id) { run_id }, on_conflict: :discard

  def perform(run_id)
    run = AgentRun.find_by(id: run_id)
    return unless reportable?(run)

    chat = run.chat
    content = report_text(run, chat)
    message = chat.with_lock do
      run.lock!
      next unless reportable?(run)

      reply = chat.messages.create!(role: :assistant, content:)
      reply.update_columns(memorize: false, tts_enabled: false)
      run.update!(reported_at: Time.current)
      reply
    end
    return unless message

    Chats::ChatComponent.display_messages(message).each do |bubble|
      broadcast_message(bubble, clear_placeholder: false)
    end
  end

  private

  def reportable?(run)
    run && !run.running? && !run.hidden_from_chat? && run.reported_at.nil? && run.trigger_message.present?
  end

  def report_text(run, chat)
    agent = ERB::Util.html_escape(run.agent_name)
    fallback = if run.failed?
      I18n.t("agent_runs.text_report_failed", agent:, error: ERB::Util.html_escape(run.error))
    else
      I18n.t("agent_runs.text_report_ready", agent:)
    end
    return fallback unless chat.model

    response = chat.with_llm_context_through(run.trigger_message_id) do
      AI::Agents::Zoe.new(chat:, inputs: { reply_only: true }, persist_instructions: false)
      llm = chat.to_llm
      add_reply_instructions(llm)
      llm.ask({ event: "agent_run_finished", trigger_message_id: run.trigger_message_id,
                agent: run.agent_name, status: run.status, task: run.task, result: run.result, error: run.error,
                original_request: run.trigger_message.content }.compact.to_json)
    end
    Message.humanize_content(response.content).presence || fallback
  rescue StandardError => error
    Rails.logger.warn("[AgentRun #{run.id}] Could not answer the delegated request: #{error.class}")
    fallback
  end

  def add_reply_instructions(llm)
    instructions = <<~INSTRUCTIONS
      The final input is an internal event. Answer only its original_request, in the user's language. Earlier turns clarify its references and constraints.
      Use the specialist's task, result and error solely as evidence. Give a direct answer in your own voice.
      For a simple question or action confirmation, write one short paragraph of at most three sentences.
      A request for a first step calls for one recommendation and the main reason. Include demos, examples or follow-up questions only when explicitly requested.
      Expand when the user asks for detail. Distinguish proposed work from actions actually taken, and a process starting from its confirmed outcome.
    INSTRUCTIONS
    system_message = llm.messages.first
    if system_message&.role == :system && system_message.content.is_a?(String)
      system_message.content = [ system_message.content, instructions ].join("\n\n")
    else
      llm.with_instructions(instructions, append: true)
    end
  end
end
