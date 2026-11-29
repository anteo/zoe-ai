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
    if run.failed?
      return I18n.t("agent_runs.text_report_failed", agent:, error: ERB::Util.html_escape(run.error))
    end

    fallback = I18n.t("agent_runs.text_report_ready", agent:)
    model = chat.model
    return fallback unless model

    reporter = AI.chat(model: model.model_id, provider: model.provider)
    reporter.with_instructions(<<~INSTRUCTIONS)
      You are #{chat.partner.name}, replying in an ongoing conversation.

      #{chat.partner_conversation_instructions}

      Answer the original user request directly and in its language. Use the preceding conversation to understand what the user means.
      Treat the specialist's findings as evidence. If the user asks for your opinion, lead with your own assessment and give the reason that matters most.
      Default to one short, natural paragraph. Expand when the user asks for detail or the conclusion needs explanation.
      Skip generic report headings and routine steps. Include technical details only when they answer the request or affect the conclusion.
      For an action request, lead with the outcome and mention any material caveats. The full specialist report is available in the agent dialog.
      Base the outcome of a command on its observed exit or verified final state. If the agent only reports a launch,
      say that the outcome is still unknown. Mention future monitoring only if a live run is known to be tracking it.
    INSTRUCTIONS
    outcome = {
      preceding_conversation: preceding_conversation(chat, run.trigger_message_id),
      request: run.trigger_message.content, agent: run.agent_name, task: run.task, result: run.result
    }
    Message.humanize_content(reporter.ask(outcome.to_json).content).presence || fallback
  rescue StandardError => error
    Rails.logger.warn("[AgentRun #{run.id}] Could not summarize the delegated result: #{error.class}")
    fallback
  end

  def preceding_conversation(chat, message_id)
    messages = chat.messages.where(role: %w[user assistant], id: ...message_id).where.not(content: [ nil, "" ])
    messages.reorder(id: :desc).limit(8).pluck(:role, :content).reverse.map do |role, content|
      { role:, content: Message.humanize_content(content).truncate(1_500) }
    end
  end
end
