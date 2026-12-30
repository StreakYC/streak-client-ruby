# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Runs when a box in pipelineKey moves between stages. When both enteringStageKey and leavingStageKey are set, the
    # move must match both.
    class BoxStageChangedAgentTriggerBody < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: true

      field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

      field :entering_stage_key, -> { String }, optional: true, nullable: true, api_name: "enteringStageKey"

      field :leaving_stage_key, -> { String }, optional: true, nullable: true, api_name: "leavingStageKey"
    end
  end
end
