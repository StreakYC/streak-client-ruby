# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An invocation and its original trigger payload.
    class AgentInvocationDetail < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :state, -> { String }, optional: false, nullable: false

      field :session_id, -> { String }, optional: true, nullable: true, api_name: "sessionId"

      field :scope_id, -> { String }, optional: false, nullable: false, api_name: "scopeId"

      field :claim_policy, -> { String }, optional: false, nullable: false, api_name: "claimPolicy"

      field :created_at, -> { Integer }, optional: false, nullable: false, api_name: "createdAt"

      field :scheduled_at, -> { Integer }, optional: false, nullable: false, api_name: "scheduledAt"

      field :trigger_kinds, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "triggerKinds"

      field :reason, -> { String }, optional: true, nullable: true

      field :skipped, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :references, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: false

      field :payload, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true
    end
  end
end
