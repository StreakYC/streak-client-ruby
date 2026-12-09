# frozen_string_literal: true

module StreakCRM
  module Teams
    module Types
      class TeamUpdateBody < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :name, -> { String }, optional: true, nullable: true

        field :sharing_restricted_to_team, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "sharingRestrictedToTeam"

        field :automatically_approve_join_requests, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "automaticallyApproveJoinRequests"

        field :automatically_send_invoice_emails, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "automaticallySendInvoiceEmails"

        field :emails_to_send_invoice_to, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailsToSendInvoiceTo"

        field :members, -> { Internal::Types::Array[StreakCRM::Types::TeamMemberUpdate] }, optional: true, nullable: true

        field :contact_org_list_permissions, -> { Internal::Types::Hash[String, StreakCRM::Types::TeamBasedPermissionsUpdate] }, optional: true, nullable: true, api_name: "contactOrgListPermissions"

        field :contact_settings, -> { StreakCRM::Types::TeamFieldSettingsUpdate }, optional: true, nullable: true, api_name: "contactSettings"

        field :organization_settings, -> { StreakCRM::Types::TeamFieldSettingsUpdate }, optional: true, nullable: true, api_name: "organizationSettings"
      end
    end
  end
end
