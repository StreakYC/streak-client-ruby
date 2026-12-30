# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AgentTriggerInboxScope
      extend Streak_crm::Internal::Types::Enum

      TEAM = "TEAM"
      SPECIFIC_TEAM_MEMBERS = "SPECIFIC_TEAM_MEMBERS"
    end
  end
end
