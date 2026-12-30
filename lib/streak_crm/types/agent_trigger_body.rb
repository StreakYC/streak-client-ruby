# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A trigger to configure on the agent.
    class AgentTriggerBody < Internal::Types::Model
      extend Streak_crm::Internal::Types::Union

      discriminant :kind

      member -> { Streak_crm::Types::BoxUpdatedAgentTriggerBody }, key: "BOX_UPDATED"

      member -> { Streak_crm::Types::BoxAssignmentChangedAgentTriggerBody }, key: "BOX_ASSIGNMENT_CHANGED"

      member -> { Streak_crm::Types::MentionedInCommentAgentTriggerBody }, key: "MENTIONED_IN_COMMENT"

      member -> { Streak_crm::Types::BoxCreatedAgentTriggerBody }, key: "BOX_CREATED"

      member -> { Streak_crm::Types::BoxStageChangedAgentTriggerBody }, key: "BOX_STAGE_CHANGED"

      member -> { Streak_crm::Types::ScheduleAgentTriggerBody }, key: "SCHEDULE"

      member -> { Streak_crm::Types::WebhookAgentTriggerBody }, key: "WEBHOOK"

      member -> { Streak_crm::Types::IncomingMessageAgentTriggerBody }, key: "INCOMING_MESSAGE"
    end
  end
end
