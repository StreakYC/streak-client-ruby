# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An attendee or organizer of a Google Calendar event.
    class CalendarEventAttendee < Internal::Types::Model
      field :email, -> { String }, optional: true, nullable: true

      field :display_name, -> { String }, optional: true, nullable: true, api_name: "displayName"

      field :organizer, -> { Internal::Types::Boolean }, optional: true, nullable: true

      field :optional, -> { Internal::Types::Boolean }, optional: true, nullable: true

      field :response_status, -> { String }, optional: true, nullable: true, api_name: "responseStatus"
    end
  end
end
