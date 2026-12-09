# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A box and its recent teammate viewers.
    class TrendingBox < Internal::Types::Model
      field :box, -> { StreakCRM::Types::Box }, optional: false, nullable: false

      field :viewer_count, -> { Integer }, optional: false, nullable: false, api_name: "viewerCount"

      field :viewers, -> { Internal::Types::Array[StreakCRM::Types::UserBrief] }, optional: false, nullable: false
    end
  end
end
