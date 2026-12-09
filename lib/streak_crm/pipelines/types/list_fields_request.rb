# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Types
      class ListFieldsRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"
      end
    end
  end
end
