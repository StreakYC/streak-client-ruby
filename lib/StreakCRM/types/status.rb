# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module Status
      extend StreakCRM::Internal::Types::Enum

      DRAFT = "DRAFT"
      SENT = "SENT"
      REJECTED = "REJECTED"
      RESOLVED_UNKNOWN = "RESOLVED_UNKNOWN"
    end
  end
end
