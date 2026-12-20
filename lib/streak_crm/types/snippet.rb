# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A reusable email template, personal or shared with a pipeline.
    class Snippet < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :snippet_name, -> { String }, optional: true, nullable: true, api_name: "snippetName"

      field :snippet_text, -> { String }, optional: true, nullable: true, api_name: "snippetText"

      field :snippet_type, -> { Streak_crm::Types::SnippetType }, optional: false, nullable: false, api_name: "snippetType"

      field :subject, -> { String }, optional: true, nullable: true

      field :template, -> { Streak_crm::Types::SnippetTemplate }, optional: true, nullable: true

      field :snippet_key_shortcut, -> { String }, optional: true, nullable: true, api_name: "snippetKeyShortcut"

      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

      field :part_of_pipeline, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "partOfPipeline"

      field :creation_date, -> { Integer }, optional: true, nullable: true, api_name: "creationDate"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"
    end
  end
end
