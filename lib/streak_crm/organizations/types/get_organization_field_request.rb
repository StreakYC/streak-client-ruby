# frozen_string_literal: true

module Streak_crm
  module Organizations
    module Types
      class GetOrganizationFieldRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"
      end
    end
  end
end
