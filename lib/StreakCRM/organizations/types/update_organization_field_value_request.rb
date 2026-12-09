# frozen_string_literal: true

module StreakCRM
  module Organizations
    module Types
      class UpdateOrganizationFieldValueRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :organization_key, -> { String }, optional: false, nullable: false, api_name: "organizationKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"

        field :body, -> { StreakCRM::Types::DirectoryFieldValueUpdateBody }, optional: false, nullable: false
      end
    end
  end
end
