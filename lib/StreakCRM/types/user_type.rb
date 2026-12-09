# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module UserType
      extend StreakCRM::Internal::Types::Enum

      HUMAN = "HUMAN"
      AGENT = "AGENT"
    end
  end
end
