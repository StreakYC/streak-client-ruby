# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AgentStatus
      extend Streak_crm::Internal::Types::Enum

      DRAFT = "DRAFT"
      ACTIVE = "ACTIVE"
      PAUSED = "PAUSED"
    end
  end
end
