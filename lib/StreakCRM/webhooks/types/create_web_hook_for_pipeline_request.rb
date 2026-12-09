# frozen_string_literal: true

module StreakCRM
  module Webhooks
    module Types
      class CreateWebHookForPipelineRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :body, -> { StreakCRM::Types::WebHookCreateBody }, optional: false, nullable: false
      end
    end
  end
end
