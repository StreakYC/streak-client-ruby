# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Summary and changes reported by an agent run.
    class AgentRunOutput < Internal::Types::Model
      field :summary, -> { String }, optional: true, nullable: true

      field :short_summary, -> { String }, optional: true, nullable: true, api_name: "shortSummary"

      field :did_mutation, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "didMutation"

      field :mutations, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
