# frozen_string_literal: true

module StreakCRM
  module Contacts
    module Types
      class CreateContactFieldRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :body, -> { StreakCRM::Types::DirectoryFieldBody }, optional: false, nullable: false
      end
    end
  end
end
