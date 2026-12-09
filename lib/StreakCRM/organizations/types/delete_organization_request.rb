# frozen_string_literal: true

module StreakCRM
  module Organizations
    module Types
      class DeleteOrganizationRequest < Internal::Types::Model
        field :organization_key, -> { String }, optional: false, nullable: false, api_name: "organizationKey"
      end
    end
  end
end
