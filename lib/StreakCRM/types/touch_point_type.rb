# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module TouchPointType
      extend StreakCRM::Internal::Types::Enum

      EMAIL = "EMAIL"
      CALL = "CALL"
      MEETING = "MEETING"
    end
  end
end
