# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module TouchPointType
      extend Streak_crm::Internal::Types::Enum

      EMAIL = "EMAIL"
      CALL = "CALL"
      MEETING = "MEETING"
    end
  end
end
