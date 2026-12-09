# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ActionType
      extend Streak_crm::Internal::Types::Enum

      EMAIL = "EMAIL"
      SCHEDULE = "SCHEDULE"
      CALL = "CALL"
      FOLLOW_UP = "FOLLOW_UP"
    end
  end
end
