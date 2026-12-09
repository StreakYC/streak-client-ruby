# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Conference provider and ways to join an event.
    class CalendarEventConferenceData < Internal::Types::Model
      field :conference_id, -> { String }, optional: true, nullable: true, api_name: "conferenceId"

      field :conference_solution, -> { Streak_crm::Types::CalendarEventConferenceSolution }, optional: true, nullable: true, api_name: "conferenceSolution"

      field :entry_points, -> { Internal::Types::Array[Streak_crm::Types::CalendarEventConferenceEntryPoint] }, optional: false, nullable: false, api_name: "entryPoints"

      field :notes, -> { String }, optional: true, nullable: true
    end
  end
end
