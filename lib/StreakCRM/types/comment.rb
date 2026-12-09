# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A comment or reply attached to a box.
    class Comment < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :newsfeed_entry_key, -> { String }, optional: true, nullable: true, api_name: "newsfeedEntryKey"

      field :timestamp, -> { Integer }, optional: true, nullable: true

      field :message, -> { String }, optional: true, nullable: true

      field :mentions, -> { Internal::Types::Array[StreakCRM::Types::CommentMention] }, optional: false, nullable: false

      field :parent, -> { String }, optional: true, nullable: true

      field :children, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :reactions, -> { Internal::Types::Array[StreakCRM::Types::CommentReaction] }, optional: false, nullable: false

      field :reaction_summary, -> { Internal::Types::Array[StreakCRM::Types::CommentReactionSummary] }, optional: false, nullable: false, api_name: "reactionSummary"

      field :last_saved_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSavedTimestamp"
    end
  end
end
