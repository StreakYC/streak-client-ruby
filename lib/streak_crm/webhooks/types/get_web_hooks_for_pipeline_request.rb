# frozen_string_literal: true

module Streak_crm
  module Webhooks
    module Types
      class GetWebHooksForPipelineRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
