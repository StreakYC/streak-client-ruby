# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module ReminderStatus
      extend StreakCRM::Internal::Types::Enum

      NONE = "NONE"
      SCHEDULED = "SCHEDULED"
      REMINDED = "REMINDED"
      ERROR_ON_REMINDER = "ERROR_ON_REMINDER"
      NOT_REMINDED_BECAUSE_TASK_DONE = "NOT_REMINDED_BECAUSE_TASK_DONE"
    end
  end
end
