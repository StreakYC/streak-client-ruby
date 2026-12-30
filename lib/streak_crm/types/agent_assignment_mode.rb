# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AgentAssignmentMode
      extend Streak_crm::Internal::Types::Enum

      MANUAL = "MANUAL"
      AUTOMATIC = "AUTOMATIC"
    end
  end
end
