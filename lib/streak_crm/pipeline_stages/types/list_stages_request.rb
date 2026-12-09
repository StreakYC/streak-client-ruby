# frozen_string_literal: true

module Streak_crm
  module PipelineStages
    module Types
      class ListStagesRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"
      end
    end
  end
end
