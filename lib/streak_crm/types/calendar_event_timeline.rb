# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A synced Google Calendar event linked to a box.
    class CalendarEventTimeline < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :is_no_show, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isNoShow"

      field :gemini_notes_summary, -> { String }, optional: true, nullable: true, api_name: "geminiNotesSummary"

      field :google_calendar_event, -> { Streak_crm::Types::GoogleCalendarEvent }, optional: false, nullable: false, api_name: "googleCalendarEvent"
    end
  end
end
