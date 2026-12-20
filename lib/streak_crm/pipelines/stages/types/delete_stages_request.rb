# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Stages
      module Types
        class DeleteStagesRequest < Internal::Types::Model
          field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

          field :stage_key, -> { String }, optional: false, nullable: false, api_name: "stageKey"
        end
      end
    end
  end
end
