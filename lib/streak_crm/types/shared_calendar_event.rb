# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A calendar event an external agent created on a box on behalf of a user.
    class SharedCalendarEvent < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :last_updated_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastUpdatedTimestamp"

      field :event_id, -> { String }, optional: false, nullable: false, api_name: "eventId"

      field :calendar_id, -> { String }, optional: false, nullable: false, api_name: "calendarId"

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :for_user_key, -> { String }, optional: false, nullable: false, api_name: "forUserKey"

      field :contact_email, -> { String }, optional: false, nullable: false, api_name: "contactEmail"

      field :creation_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "creationTimestamp"
    end
  end
end
