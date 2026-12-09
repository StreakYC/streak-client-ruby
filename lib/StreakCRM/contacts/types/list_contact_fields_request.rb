# frozen_string_literal: true

module StreakCRM
  module Contacts
    module Types
      class ListContactFieldsRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"
      end
    end
  end
end
