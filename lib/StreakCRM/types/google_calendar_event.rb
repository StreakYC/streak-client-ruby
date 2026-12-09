# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Google Calendar event details available on a box timeline.
    class GoogleCalendarEvent < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :i_cal_uid, -> { String }, optional: true, nullable: true, api_name: "iCalUID"

      field :summary, -> { String }, optional: true, nullable: true

      field :description, -> { String }, optional: true, nullable: true

      field :location, -> { String }, optional: true, nullable: true

      field :status, -> { String }, optional: true, nullable: true

      field :html_link, -> { String }, optional: true, nullable: true, api_name: "htmlLink"

      field :hangout_link, -> { String }, optional: true, nullable: true, api_name: "hangoutLink"

      field :conference_data, -> { StreakCRM::Types::CalendarEventConferenceData }, optional: true, nullable: true, api_name: "conferenceData"

      field :recurrence, -> { Internal::Types::Array[String] }, optional: true, nullable: true

      field :recurring_event_id, -> { String }, optional: true, nullable: true, api_name: "recurringEventId"

      field :start, -> { StreakCRM::Types::CalendarEventTime }, optional: true, nullable: true

      field :end_, -> { StreakCRM::Types::CalendarEventTime }, optional: true, nullable: true, api_name: "end"

      field :attendees, -> { Internal::Types::Array[StreakCRM::Types::CalendarEventAttendee] }, optional: false, nullable: false

      field :organizer, -> { StreakCRM::Types::CalendarEventAttendee }, optional: true, nullable: true

      field :attachments, -> { Internal::Types::Array[StreakCRM::Types::CalendarEventAttachment] }, optional: false, nullable: false

      field :updated, -> { String }, optional: true, nullable: true
    end
  end
end
