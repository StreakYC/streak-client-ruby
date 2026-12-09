# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A permission-filtered summary of a boxed email thread.
    class UnifiedThreadSummary < Internal::Types::Model
      field :creator_key, -> { String }, optional: true, nullable: true, api_name: "creatorKey"

      field :box_key, -> { String }, optional: true, nullable: true, api_name: "boxKey"

      field :box_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "boxKeys"

      field :thread_gmail_id, -> { String }, optional: true, nullable: true, api_name: "threadGmailId"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

      field :creation_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :key, -> { String }, optional: true, nullable: true

      field :is_requesting_user_owner, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isRequestingUserOwner"

      field :does_requesting_user_have_thread, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "doesRequestingUserHaveThread"

      field :requesting_user_thread_gmail_id, -> { String }, optional: true, nullable: true, api_name: "requestingUserThreadGmailId"

      field :last_email_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastEmailTimestamp"

      field :number_of_emails, -> { Integer }, optional: false, nullable: false, api_name: "numberOfEmails"

      field :subject, -> { String }, optional: true, nullable: true

      field :file_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "fileKeys"

      field :autobox_links, -> { Internal::Types::Array[Streak_crm::Types::ThreadAutobox] }, optional: false, nullable: false, api_name: "autoboxLinks"

      field :email_addresses, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "emailAddresses"

      field :last_email_from, -> { String }, optional: true, nullable: true, api_name: "lastEmailFrom"

      field :names, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :last_saved_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSavedTimestamp"

      field :sender_email_send_timestamp_pairs, -> { Internal::Types::Array[Streak_crm::Types::ThreadSenderTimestamp] }, optional: true, nullable: true, api_name: "senderEmailSendTimestampPairs"

      field :sources, -> { Internal::Types::Array[Streak_crm::Types::ThreadMessageSource] }, optional: false, nullable: false
    end
  end
end
