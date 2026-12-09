# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Conference provider and ways to join an event.
    class CalendarEventConferenceData < Internal::Types::Model
      field :conference_id, -> { String }, optional: true, nullable: true, api_name: "conferenceId"

      field :conference_solution, -> { StreakCRM::Types::CalendarEventConferenceSolution }, optional: true, nullable: true, api_name: "conferenceSolution"

      field :entry_points, -> { Internal::Types::Array[StreakCRM::Types::CalendarEventConferenceEntryPoint] }, optional: false, nullable: false, api_name: "entryPoints"

      field :notes, -> { String }, optional: true, nullable: true
    end
  end
end
