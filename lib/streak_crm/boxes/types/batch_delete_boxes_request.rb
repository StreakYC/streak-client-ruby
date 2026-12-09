# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class BatchDeleteBoxesRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :body, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end
