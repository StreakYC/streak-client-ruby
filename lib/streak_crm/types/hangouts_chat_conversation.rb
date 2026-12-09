# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A Google Chat conversation linked to a box.
    class HangoutsChatConversation < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :space_name, -> { String }, optional: false, nullable: false, api_name: "spaceName"

      field :conversation_name, -> { String }, optional: false, nullable: false, api_name: "conversationName"

      field :creation_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "creationTimestamp"

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :open_url, -> { String }, optional: false, nullable: false, api_name: "openUrl"

      field :last_saved_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSavedTimestamp"

      field :last_message_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastMessageTimestamp"

      field :num_messages, -> { Integer }, optional: false, nullable: false, api_name: "numMessages"

      field :summary_text, -> { String }, optional: true, nullable: true, api_name: "summaryText"

      field :google_profile_ids_participating, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "googleProfileIdsParticipating"
    end
  end
end
