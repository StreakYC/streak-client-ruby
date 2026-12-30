# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AgentTriggerKind
      extend Streak_crm::Internal::Types::Enum

      BOX_UPDATED = "BOX_UPDATED"
      BOX_ASSIGNMENT_CHANGED = "BOX_ASSIGNMENT_CHANGED"
      MENTIONED_IN_COMMENT = "MENTIONED_IN_COMMENT"
      BOX_CREATED = "BOX_CREATED"
      BOX_STAGE_CHANGED = "BOX_STAGE_CHANGED"
      SCHEDULE = "SCHEDULE"
      WEBHOOK = "WEBHOOK"
      INCOMING_MESSAGE = "INCOMING_MESSAGE"
    end
  end
end
