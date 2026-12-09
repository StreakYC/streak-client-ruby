# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Search results grouped by legacy result collection name.
    class SearchResults < Internal::Types::Model
      field :boxes, -> { Internal::Types::Array[StreakCRM::Types::SearchBoxResult] }, optional: false, nullable: false

      field :contacts, -> { Internal::Types::Array[StreakCRM::Types::SearchContactResult] }, optional: false, nullable: false

      field :orgs, -> { Internal::Types::Array[StreakCRM::Types::SearchOrganizationResult] }, optional: false, nullable: false
    end
  end
end
