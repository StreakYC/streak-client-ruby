# frozen_string_literal: true

module StreakCRM
  module Pipelines
    module Types
      class CreateFieldRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :body, -> { StreakCRM::Types::PipelineFieldCreate }, optional: false, nullable: false
      end
    end
  end
end
