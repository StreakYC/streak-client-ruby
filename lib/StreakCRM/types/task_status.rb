# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module TaskStatus
      extend StreakCRM::Internal::Types::Enum

      NOT_DONE = "NOT_DONE"
      DONE = "DONE"
    end
  end
end
