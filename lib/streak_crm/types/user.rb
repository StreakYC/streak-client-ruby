# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class User < Internal::Types::Model
      field :email, -> { String }, optional: false, nullable: false

      field :creation_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastUpdatedTimestamp"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"

      field :last_seen_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSeenTimestamp"

      field :google_profile_id, -> { String }, optional: true, nullable: true, api_name: "googleProfileId"

      field :google_profile_photo_url, -> { String }, optional: true, nullable: true, api_name: "googleProfilePhotoUrl"

      field :avatar_icon, -> { Streak_crm::Types::ColoredIcon }, optional: true, nullable: true, api_name: "avatarIcon"

      field :google_profile_link, -> { String }, optional: true, nullable: true, api_name: "googleProfileLink"

      field :google_profile_full_name, -> { String }, optional: true, nullable: true, api_name: "googleProfileFullName"

      field :google_profile_first_name, -> { String }, optional: true, nullable: true, api_name: "googleProfileFirstName"

      field :google_profile_last_name, -> { String }, optional: true, nullable: true, api_name: "googleProfileLastName"

      field :timezone_id, -> { String }, optional: true, nullable: true, api_name: "timezoneId"

      field :user_type, -> { Streak_crm::Types::UserType }, optional: false, nullable: false, api_name: "userType"

      field :security_report_on_teams_pipelines, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "securityReportOnTeamsPipelines"

      field :external_sharing_restriction_on_teams_pipelines, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "externalSharingRestrictionOnTeamsPipelines"

      field :automatically_send_invoice_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "automaticallySendInvoiceEmails"

      field :emails_to_send_invoice_to, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailsToSendInvoiceTo"

      field :customer_specified_invoice_data, -> { String }, optional: true, nullable: true, api_name: "customerSpecifiedInvoiceData"

      field :first_oauth_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstOauthTimestamp"

      field :wants_task_digest_email, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "wantsTaskDigestEmail"

      field :display_name, -> { String }, optional: false, nullable: false, api_name: "displayName"

      field :key, -> { String }, optional: false, nullable: false
    end
  end
end
