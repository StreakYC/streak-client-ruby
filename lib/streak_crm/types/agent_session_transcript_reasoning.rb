# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A reasoning summary reported by the agent.
    class AgentSessionTranscriptReasoning < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :timestamp, -> { Integer }, optional: true, nullable: true

      field :text, -> { String }, optional: false, nullable: false
    end
  end
end
