# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class ListOrganizationBoxesRequest < Internal::Types::Model
        field :organization_key, -> { String }, optional: false, nullable: false, api_name: "organizationKey"

        field :cursor, -> { String }, optional: true, nullable: true
      end
    end
  end
end
