# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A message from the agent.
    class AgentSessionTranscriptMessage < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :timestamp, -> { Integer }, optional: true, nullable: true

      field :text, -> { String }, optional: false, nullable: false
    end
  end
end
