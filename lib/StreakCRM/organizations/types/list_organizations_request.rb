# frozen_string_literal: true

module StreakCRM
  module Organizations
    module Types
      class ListOrganizationsRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :cursor, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
