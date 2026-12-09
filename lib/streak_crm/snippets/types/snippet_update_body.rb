# frozen_string_literal: true

module Streak_crm
  module Snippets
    module Types
      class SnippetUpdateBody < Internal::Types::Model
        field :snippet_key, -> { String }, optional: false, nullable: false, api_name: "snippetKey"

        field :snippet_name, -> { String }, optional: true, nullable: true, api_name: "snippetName"

        field :snippet_text, -> { String }, optional: true, nullable: true, api_name: "snippetText"

        field :subject, -> { String }, optional: true, nullable: true

        field :snippet_key_shortcut, -> { String }, optional: true, nullable: true, api_name: "snippetKeyShortcut"

        field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

        field :part_of_pipeline, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "partOfPipeline"
      end
    end
  end
end
