# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module Status
      extend Streak_crm::Internal::Types::Enum

      DRAFT = "DRAFT"
      SENT = "SENT"
      REJECTED = "REJECTED"
      RESOLVED_UNKNOWN = "RESOLVED_UNKNOWN"
    end
  end
end
