# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Runs when a box is created in one of pipelineKeys.
    class BoxCreatedAgentTriggerBody < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: true

      field :pipeline_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "pipelineKeys"
    end
  end
end
