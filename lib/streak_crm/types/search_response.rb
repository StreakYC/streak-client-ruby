# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Response returned by the legacy v1 search endpoint.
    class SearchResponse < Internal::Types::Model
      field :results, -> { Streak_crm::Types::SearchResults }, optional: false, nullable: false

      field :query, -> { String }, optional: true, nullable: true

      field :page, -> { Integer }, optional: false, nullable: false
    end
  end
end
