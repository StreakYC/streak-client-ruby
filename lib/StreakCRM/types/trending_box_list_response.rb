# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A list of TrendingBox(s).
    class TrendingBoxListResponse < Internal::Types::Model
      field :results, -> { Internal::Types::Array[StreakCRM::Types::TrendingBox] }, optional: false, nullable: false
    end
  end
end
