# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An activity recorded on a box or pipeline.
    class NewsfeedEntry < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :creator_key, -> { String }, optional: true, nullable: true, api_name: "creatorKey"

      field :timestamp, -> { Integer }, optional: true, nullable: true

      field :newsfeed_entry_scope, -> { String }, optional: true, nullable: true, api_name: "newsfeedEntryScope"

      field :newsfeed_entry_operation, -> { String }, optional: true, nullable: true, api_name: "newsfeedEntryOperation"

      field :newsfeed_entry_specific, -> { String }, optional: true, nullable: true, api_name: "newsfeedEntrySpecific"

      field :specific_variables, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: false, api_name: "specificVariables"

      field :box_key, -> { String }, optional: true, nullable: true, api_name: "boxKey"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

      field :moved, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :story_text_global, -> { String }, optional: true, nullable: true, api_name: "storyTextGlobal"

      field :story_text_pipeline, -> { String }, optional: true, nullable: true, api_name: "storyTextPipeline"

      field :story_text_box, -> { String }, optional: true, nullable: true, api_name: "storyTextBox"

      field :user_text, -> { String }, optional: true, nullable: true, api_name: "userText"

      field :expanded_user_text, -> { String }, optional: true, nullable: true, api_name: "expandedUserText"

      field :detail_text, -> { String }, optional: true, nullable: true, api_name: "detailText"

      field :user_image_url, -> { String }, optional: true, nullable: true, api_name: "userImageUrl"

      field :collapsed_entries, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "collapsedEntries"

      field :last_saved_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSavedTimestamp"
    end
  end
end
