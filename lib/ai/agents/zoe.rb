module AI
  module Agents
    class Zoe < BaseAgent
      agent_key :zoe
      chat_model ::Chat
      tools do
        items = [
          Tools::EventSearch,
          Tools::Draw,
          Tools::ManagePostponedMessages,
          Tools::AddCharacterImage,
          Tools::SetCharacterAvatar,
          Tools::ManageOwnInstructions,
          Tools::GetChatHistory,
          Tools::AgentHistory,
          Tools::DelegateTask
        ]

        items << Tools::FakeTool if Rails.env.development?
        items
      end
      instructions

      class << self
        private

        def apply_tools(llm_chat, runtime)
          return if runtime.try(:reply_only)

          super
        end
      end
    end
  end
end
