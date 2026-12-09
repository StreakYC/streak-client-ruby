# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Default and user-specific permissions for a system team list.
    class TeamBasedPermissions < Internal::Types::Model
      field :default_permission_set_name, -> { String }, optional: true, nullable: true, api_name: "defaultPermissionSetName"

      field :acl_entries, -> { Internal::Types::Array[StreakCRM::Types::TeamACLEntry] }, optional: false, nullable: false, api_name: "aclEntries"
    end
  end
end
