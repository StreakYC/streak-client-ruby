# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ReminderStatus
      extend Streak_crm::Internal::Types::Enum

      NONE = "NONE"
      SCHEDULED = "SCHEDULED"
      REMINDED = "REMINDED"
      ERROR_ON_REMINDER = "ERROR_ON_REMINDER"
      NOT_REMINDED_BECAUSE_TASK_DONE = "NOT_REMINDED_BECAUSE_TASK_DONE"
    end
  end
end
