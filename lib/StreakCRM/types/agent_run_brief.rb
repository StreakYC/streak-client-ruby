# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Basic details and output of an agent run.
    class AgentRunBrief < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :state, -> { String }, optional: false, nullable: false

      field :duration_seconds, -> { Integer }, optional: false, nullable: false, api_name: "durationSeconds"

      field :output, -> { StreakCRM::Types::AgentRunOutput }, optional: true, nullable: true
    end
  end
end
