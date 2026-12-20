# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Fields
      module Types
        class DeleteFieldsRequest < Internal::Types::Model
          field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

          field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"
        end
      end
    end
  end
end
