# frozen_string_literal: true

module StreakCRM
  module Organizations
    module Types
      class DeleteOrganizationFieldRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"
      end
    end
  end
end
