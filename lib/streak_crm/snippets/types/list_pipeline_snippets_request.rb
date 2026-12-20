# frozen_string_literal: true

module Streak_crm
  module Snippets
    module Types
      class ListPipelineSnippetsRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :include_template, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "includeTemplate"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
