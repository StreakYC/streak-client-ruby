# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A page of box activity, with related items grouped under their parent.
    class BoxTimeline < Internal::Types::Model
      field :next_page, -> { String }, optional: true, nullable: true, api_name: "nextPage"

      field :entries, -> { Internal::Types::Array[Streak_crm::Types::BoxTimelineEntry] }, optional: false, nullable: false
    end
  end
end
