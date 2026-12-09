# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module APIKeyType
      extend Streak_crm::Internal::Types::Enum

      USER = "USER"
      TEAM = "TEAM"
    end
  end
end
