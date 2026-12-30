# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Runs when a user whose inbox inboxScope covers receives or sends a new email, and the email looks relevant to the
    # agent's playbook. Only inboxes of users who have enabled email sharing with a team the agent is on are covered. An
    # email that reaches several of those inboxes runs the agent once.
    class IncomingMessageAgentTriggerBody < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: true

      field :inbox_scope, -> { Streak_crm::Types::AgentTriggerInboxScope }, optional: false, nullable: false, api_name: "inboxScope"

      field :team_member_user_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "teamMemberUserKeys"

      field :message_scope, -> { Streak_crm::Types::AgentTriggerMessageScope }, optional: false, nullable: false, api_name: "messageScope"
    end
  end
end
