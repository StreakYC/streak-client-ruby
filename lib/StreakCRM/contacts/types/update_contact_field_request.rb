# frozen_string_literal: true

module StreakCRM
  module Contacts
    module Types
      class UpdateContactFieldRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"

        field :body, -> { StreakCRM::Types::DirectoryFieldBody }, optional: false, nullable: false
      end
    end
  end
end
