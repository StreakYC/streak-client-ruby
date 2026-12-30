# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Runs when a box changes. boxScope decides which boxes.
    class BoxUpdatedAgentTriggerBody < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: true

      field :box_scope, -> { Streak_crm::Types::AgentTriggerBoxScope }, optional: false, nullable: false, api_name: "boxScope"

      field :pipeline_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "pipelineKeys"
    end
  end
end
