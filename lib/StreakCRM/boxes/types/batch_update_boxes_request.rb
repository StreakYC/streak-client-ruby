# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class BatchUpdateBoxesRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :override_validator, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "overrideValidator"

        field :body, -> { Internal::Types::Array[StreakCRM::Types::BoxBatchUpdateBody] }, optional: false, nullable: false
      end
    end
  end
end
