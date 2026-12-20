# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A Streak team and its membership, sharing, billing, and directory settings.
    class Team < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :creation_date, -> { Integer }, optional: false, nullable: false, api_name: "creationDate"

      field :creator, -> { String }, optional: false, nullable: false

      field :members, -> { Internal::Types::Array[Streak_crm::Types::TeamMember] }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :sharing_restricted_to_team, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "sharingRestrictedToTeam"

      field :api_key_creation_restricted_to_owners, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "apiKeyCreationRestrictedToOwners"

      field :mcp_access_restricted_to_owners, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "mcpAccessRestrictedToOwners"

      field :automatically_approve_join_requests, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "automaticallyApproveJoinRequests"

      field :automatically_send_invoice_emails, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "automaticallySendInvoiceEmails"

      field :emails_to_send_invoice_to, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "emailsToSendInvoiceTo"

      field :billing_admin, -> { String }, optional: true, nullable: true, api_name: "billingAdmin"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"

      field :contact_org_list_permissions, -> { Internal::Types::Hash[String, Streak_crm::Types::TeamBasedPermissions] }, optional: false, nullable: false, api_name: "contactOrgListPermissions"

      field :contact_settings, -> { Streak_crm::Types::TeamFieldSettings }, optional: false, nullable: false, api_name: "contactSettings"

      field :organization_settings, -> { Streak_crm::Types::TeamFieldSettings }, optional: false, nullable: false, api_name: "organizationSettings"
    end
  end
end
