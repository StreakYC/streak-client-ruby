# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Stats for every agent user on a team.
    class AgentStatsResponse < Internal::Types::Model
      field :results, -> { Internal::Types::Array[Streak_crm::Types::AgentStats] }, optional: false, nullable: false
    end
  end
end
