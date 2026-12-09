# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Provider hosting an event's conference.
    class CalendarEventConferenceSolution < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: true

      field :icon_uri, -> { String }, optional: true, nullable: true, api_name: "iconUri"

      field :key, -> { Streak_crm::Types::CalendarEventConferenceSolutionKey }, optional: false, nullable: false
    end
  end
end
