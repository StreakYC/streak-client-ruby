# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module ActionType
      extend StreakCRM::Internal::Types::Enum

      EMAIL = "EMAIL"
      SCHEDULE = "SCHEDULE"
      CALL = "CALL"
      FOLLOW_UP = "FOLLOW_UP"
    end
  end
end
