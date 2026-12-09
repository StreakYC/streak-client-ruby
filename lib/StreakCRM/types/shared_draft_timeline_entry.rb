# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A shared draft on a box timeline.
    class SharedDraftTimelineEntry < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :timeline_date, -> { Integer }, optional: false, nullable: false, api_name: "timelineDate"

      field :obj, -> { StreakCRM::Types::SharedDraft }, optional: false, nullable: false

      field :children, -> { Internal::Types::Array[StreakCRM::Types::BoxTimelineEntry] }, optional: false, nullable: false
    end
  end
end
