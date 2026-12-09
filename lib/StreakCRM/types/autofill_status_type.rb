# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module AutofillStatusType
      extend StreakCRM::Internal::Types::Enum

      PENDING = "PENDING"
      RUNNING = "RUNNING"
      COMPLETED = "COMPLETED"
      FAILED = "FAILED"
    end
  end
end
