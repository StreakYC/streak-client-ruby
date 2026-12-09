# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Response returned by the legacy v1 search endpoint.
    class SearchResponse < Internal::Types::Model
      field :results, -> { StreakCRM::Types::SearchResults }, optional: false, nullable: false

      field :query, -> { String }, optional: true, nullable: true

      field :page, -> { Integer }, optional: false, nullable: false
    end
  end
end
