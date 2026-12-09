# frozen_string_literal: true

module Streak_crm
  module Webhooks
    module Types
      class CreateWebHookForPipelineRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :body, -> { Streak_crm::Types::WebHookCreateBody }, optional: false, nullable: false
      end
    end
  end
end
