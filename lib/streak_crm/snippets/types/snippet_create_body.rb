# frozen_string_literal: true

module Streak_crm
  module Snippets
    module Types
      class SnippetCreateBody < Internal::Types::Model
        field :snippet_name, -> { String }, optional: false, nullable: false, api_name: "snippetName"

        field :snippet_text, -> { String }, optional: true, nullable: true, api_name: "snippetText"

        field :snippet_type, -> { String }, optional: true, nullable: true, api_name: "snippetType"

        field :subject, -> { String }, optional: true, nullable: true

        field :snippet_key_shortcut, -> { String }, optional: true, nullable: true, api_name: "snippetKeyShortcut"

        field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"
      end
    end
  end
end
