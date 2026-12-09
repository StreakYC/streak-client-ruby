# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Search results grouped by legacy result collection name.
    class SearchResults < Internal::Types::Model
      field :boxes, -> { Internal::Types::Array[Streak_crm::Types::SearchBoxResult] }, optional: false, nullable: false

      field :contacts, -> { Internal::Types::Array[Streak_crm::Types::SearchContactResult] }, optional: false, nullable: false

      field :orgs, -> { Internal::Types::Array[Streak_crm::Types::SearchOrganizationResult] }, optional: false, nullable: false
    end
  end
end
