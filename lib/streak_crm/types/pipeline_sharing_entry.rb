# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineSharingEntry < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :permission_set_name, -> { String }, optional: false, nullable: false, api_name: "permissionSetName"

      field :email, -> { String }, optional: true, nullable: true

      field :display_name, -> { String }, optional: true, nullable: true, api_name: "displayName"

      field :full_name, -> { String }, optional: true, nullable: true, api_name: "fullName"

      field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

      field :image, -> { String }, optional: true, nullable: true

      field :user_type, -> { String }, optional: true, nullable: true, api_name: "userType"

      field :is_read_only, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "isReadOnly"
    end
  end
end
