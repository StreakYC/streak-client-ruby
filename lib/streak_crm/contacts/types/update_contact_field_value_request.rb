# frozen_string_literal: true

module Streak_crm
  module Contacts
    module Types
      class UpdateContactFieldValueRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :contact_key, -> { String }, optional: false, nullable: false, api_name: "contactKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"

        field :body, -> { Streak_crm::Types::DirectoryFieldValueUpdateBody }, optional: false, nullable: false
      end
    end
  end
end
