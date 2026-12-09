# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A newsfeed activity on a box timeline.
    class NewsfeedTimelineEntry < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :timeline_date, -> { Integer }, optional: false, nullable: false, api_name: "timelineDate"

      field :obj, -> { StreakCRM::Types::NewsfeedEntry }, optional: false, nullable: false

      field :children, -> { Internal::Types::Array[StreakCRM::Types::BoxTimelineEntry] }, optional: false, nullable: false
    end
  end
end
