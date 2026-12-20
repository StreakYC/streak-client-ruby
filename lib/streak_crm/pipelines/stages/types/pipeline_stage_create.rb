# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Stages
      module Types
        class PipelineStageCreate < Internal::Types::Model
          field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

          field :name, -> { String }, optional: false, nullable: false

          field :color, -> { Streak_crm::Types::PipelineStageColor }, optional: true, nullable: true
        end
      end
    end
  end
end
