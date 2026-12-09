# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineSharingEntryInput < Internal::Types::Model
      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :email, -> { String }, optional: true, nullable: true

      field :permission_set_name, -> { String }, optional: false, nullable: false, api_name: "permissionSetName"
    end
  end
end
