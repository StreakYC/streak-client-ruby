# frozen_string_literal: true

module Streak_crm
  module Organizations
    module Types
      class CreateOrganizationFieldRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :body, -> { Streak_crm::Types::DirectoryFieldBody }, optional: false, nullable: false
      end
    end
  end
end
