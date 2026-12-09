# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A file on a box timeline.
    class FileTimelineEntry < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :timeline_date, -> { Integer }, optional: false, nullable: false, api_name: "timelineDate"

      field :obj, -> { StreakCRM::Types::File }, optional: false, nullable: false

      field :children, -> { Internal::Types::Array[StreakCRM::Types::BoxTimelineEntry] }, optional: false, nullable: false
    end
  end
end
