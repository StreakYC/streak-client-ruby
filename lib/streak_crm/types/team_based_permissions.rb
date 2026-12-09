# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Default and user-specific permissions for a system team list.
    class TeamBasedPermissions < Internal::Types::Model
      field :default_permission_set_name, -> { String }, optional: true, nullable: true, api_name: "defaultPermissionSetName"

      field :acl_entries, -> { Internal::Types::Array[Streak_crm::Types::TeamACLEntry] }, optional: false, nullable: false, api_name: "aclEntries"
    end
  end
end
