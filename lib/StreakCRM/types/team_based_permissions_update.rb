# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Partial permission update for one system team list.
    class TeamBasedPermissionsUpdate < Internal::Types::Model
      field :default_permission_set_name, -> { String }, optional: true, nullable: true, api_name: "defaultPermissionSetName"

      field :acl_entries, -> { Internal::Types::Array[StreakCRM::Types::TeamACLEntryUpdate] }, optional: true, nullable: true, api_name: "aclEntries"
    end
  end
end
