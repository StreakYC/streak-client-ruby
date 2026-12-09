# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # One explicit user permission in a team list ACL.
    class TeamACLEntryUpdate < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :permission_set_name, -> { String }, optional: false, nullable: false, api_name: "permissionSetName"
    end
  end
end
