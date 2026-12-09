# frozen_string_literal: true

module StreakCRM
  module Pipelines
    module Types
      class DeletePipelineRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"
      end
    end
  end
end
