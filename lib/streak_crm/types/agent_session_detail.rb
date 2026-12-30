# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A session with its invocation inputs, full output and transcript.
    class AgentSessionDetail < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :scope_id, -> { String }, optional: false, nullable: false, api_name: "scopeId"

      field :state, -> { String }, optional: false, nullable: false

      field :started_at, -> { Integer }, optional: false, nullable: false, api_name: "startedAt"

      field :ended_at, -> { Integer }, optional: true, nullable: true, api_name: "endedAt"

      field :duration_ms, -> { Integer }, optional: false, nullable: false, api_name: "durationMs"

      field :invocations, -> { Internal::Types::Array[Streak_crm::Types::AgentInvocationDetail] }, optional: false, nullable: false

      field :subject, -> { String }, optional: true, nullable: true

      field :short_summary, -> { String }, optional: true, nullable: true, api_name: "shortSummary"

      field :mutation_count, -> { Integer }, optional: true, nullable: true, api_name: "mutationCount"

      field :summary, -> { String }, optional: true, nullable: true

      field :mutations, -> { Internal::Types::Array[String] }, optional: true, nullable: true

      field :transcript, -> { Internal::Types::Array[Streak_crm::Types::AgentSessionTranscriptEntry] }, optional: false, nullable: false
    end
  end
end
