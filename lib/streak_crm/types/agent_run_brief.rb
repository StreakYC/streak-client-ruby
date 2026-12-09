# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Basic details and output of an agent run.
    class AgentRunBrief < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :state, -> { String }, optional: false, nullable: false

      field :duration_seconds, -> { Integer }, optional: false, nullable: false, api_name: "durationSeconds"

      field :output, -> { Streak_crm::Types::AgentRunOutput }, optional: true, nullable: true
    end
  end
end
