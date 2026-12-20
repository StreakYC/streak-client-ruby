# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Fields
      module Types
        class CreateFieldsRequest < Internal::Types::Model
          field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

          field :body, -> { Streak_crm::Types::PipelineFieldCreate }, optional: false, nullable: false
        end
      end
    end
  end
end
