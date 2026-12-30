# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ToolCallStatus
      extend Streak_crm::Internal::Types::Enum

      COMPLETED = "completed"
      FAILED = "failed"
      UNKNOWN = "unknown"
    end
  end
end
