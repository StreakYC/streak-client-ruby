# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A team member's explicit permission for a system list.
    class TeamACLEntry < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :permission_set_name, -> { String }, optional: false, nullable: false, api_name: "permissionSetName"

      field :is_read_only, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isReadOnly"
    end
  end
end
