# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module APIKeyType
      extend StreakCRM::Internal::Types::Enum

      USER = "USER"
      TEAM = "TEAM"
    end
  end
end
