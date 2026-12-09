# frozen_string_literal: true

module Streak_crm
  module PipelineStages
    module Types
      class DeleteStageRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :stage_key, -> { String }, optional: false, nullable: false, api_name: "stageKey"
      end
    end
  end
end
