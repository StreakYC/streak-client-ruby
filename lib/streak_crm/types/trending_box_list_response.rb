# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A list of TrendingBox(s).
    class TrendingBoxListResponse < Internal::Types::Model
      field :results, -> { Internal::Types::Array[Streak_crm::Types::TrendingBox] }, optional: false, nullable: false
    end
  end
end
