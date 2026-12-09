# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A Hangouts Chat conversation on a box timeline.
    class HangoutsChatTimelineEntry < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :timeline_date, -> { Integer }, optional: false, nullable: false, api_name: "timelineDate"

      field :obj, -> { Streak_crm::Types::HangoutsChatConversation }, optional: false, nullable: false

      field :children, -> { Internal::Types::Array[Streak_crm::Types::BoxTimelineEntry] }, optional: false, nullable: false
    end
  end
end
