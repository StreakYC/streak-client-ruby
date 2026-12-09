# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A Streak team and its membership, sharing, billing, and directory settings.
    class Team < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :creation_date, -> { Integer }, optional: false, nullable: false, api_name: "creationDate"

      field :creator, -> { String }, optional: false, nullable: false

      field :members, -> { Internal::Types::Array[StreakCRM::Types::TeamMember] }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :sharing_restricted_to_team, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "sharingRestrictedToTeam"

      field :automatically_approve_join_requests, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "automaticallyApproveJoinRequests"

      field :automatically_send_invoice_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "automaticallySendInvoiceEmails"

      field :emails_to_send_invoice_to, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "emailsToSendInvoiceTo"

      field :billing_admin, -> { String }, optional: true, nullable: true, api_name: "billingAdmin"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"

      field :contact_org_list_permissions, -> { Internal::Types::Hash[String, StreakCRM::Types::TeamBasedPermissions] }, optional: false, nullable: false, api_name: "contactOrgListPermissions"

      field :contact_settings, -> { StreakCRM::Types::TeamFieldSettings }, optional: false, nullable: false, api_name: "contactSettings"

      field :organization_settings, -> { StreakCRM::Types::TeamFieldSettings }, optional: false, nullable: false, api_name: "organizationSettings"
    end
  end
end
