# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AutofillStatusType
      extend Streak_crm::Internal::Types::Enum

      PENDING = "PENDING"
      RUNNING = "RUNNING"
      COMPLETED = "COMPLETED"
      FAILED = "FAILED"
    end
  end
end
