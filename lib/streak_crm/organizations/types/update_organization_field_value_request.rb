# frozen_string_literal: true

module Streak_crm
  module Organizations
    module Types
      class UpdateOrganizationFieldValueRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :organization_key, -> { String }, optional: false, nullable: false, api_name: "organizationKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"

        field :body, -> { Streak_crm::Types::DirectoryFieldValueUpdateBody }, optional: false, nullable: false
      end
    end
  end
end
