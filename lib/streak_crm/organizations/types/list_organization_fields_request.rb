# frozen_string_literal: true

module Streak_crm
  module Organizations
    module Types
      class ListOrganizationFieldsRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"
      end
    end
  end
end
