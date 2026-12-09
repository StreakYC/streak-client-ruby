# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A way to join an event's conference.
    class CalendarEventConferenceEntryPoint < Internal::Types::Model
      field :entry_point_type, -> { String }, optional: true, nullable: true, api_name: "entryPointType"

      field :uri, -> { String }, optional: true, nullable: true

      field :label, -> { String }, optional: true, nullable: true

      field :meeting_code, -> { String }, optional: true, nullable: true, api_name: "meetingCode"

      field :access_code, -> { String }, optional: true, nullable: true, api_name: "accessCode"

      field :passcode, -> { String }, optional: true, nullable: true

      field :password, -> { String }, optional: true, nullable: true

      field :pin, -> { String }, optional: true, nullable: true
    end
  end
end
