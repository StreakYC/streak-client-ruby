# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A page of Team(s), with an optional continuation cursor.
    class TeamListResponseWithPaging < Internal::Types::Model
      field :has_next_page, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "hasNextPage"

      field :results, -> { Internal::Types::Array[StreakCRM::Types::Team] }, optional: false, nullable: false

      field :cursor, -> { String }, optional: true, nullable: true
    end
  end
end
