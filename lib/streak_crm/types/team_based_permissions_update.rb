# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Partial permission update for one system team list.
    class TeamBasedPermissionsUpdate < Internal::Types::Model
      field :default_permission_set_name, -> { String }, optional: true, nullable: true, api_name: "defaultPermissionSetName"

      field :acl_entries, -> { Internal::Types::Array[Streak_crm::Types::TeamACLEntryUpdate] }, optional: true, nullable: true, api_name: "aclEntries"
    end
  end
end
