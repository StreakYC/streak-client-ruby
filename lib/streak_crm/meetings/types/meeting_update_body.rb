# frozen_string_literal: true

module Streak_crm
  module Meetings
    module Types
      class MeetingUpdateBody < Internal::Types::Model
        field :meeting_key, -> { String }, optional: false, nullable: false, api_name: "meetingKey"

        field :meeting_type, -> { String }, optional: true, nullable: true, api_name: "meetingType"

        field :start_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "startTimestamp"

        field :duration, -> { Integer }, optional: true, nullable: true

        field :notes, -> { String }, optional: true, nullable: true

        field :is_draft, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "isDraft"

        field :task_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "taskKeys"
      end
    end
  end
end
