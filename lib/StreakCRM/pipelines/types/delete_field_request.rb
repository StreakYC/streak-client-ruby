# frozen_string_literal: true

module StreakCRM
  module Pipelines
    module Types
      class DeleteFieldRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"
      end
    end
  end
end
