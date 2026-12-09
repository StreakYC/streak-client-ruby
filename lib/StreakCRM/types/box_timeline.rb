# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A page of box activity, with related items grouped under their parent.
    class BoxTimeline < Internal::Types::Model
      field :next_page, -> { String }, optional: true, nullable: true, api_name: "nextPage"

      field :entries, -> { Internal::Types::Array[StreakCRM::Types::BoxTimelineEntry] }, optional: false, nullable: false
    end
  end
end
