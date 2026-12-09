# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A box and its recent teammate viewers.
    class TrendingBox < Internal::Types::Model
      field :box, -> { Streak_crm::Types::Box }, optional: false, nullable: false

      field :viewer_count, -> { Integer }, optional: false, nullable: false, api_name: "viewerCount"

      field :viewers, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false
    end
  end
end
