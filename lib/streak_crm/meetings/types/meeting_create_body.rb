# frozen_string_literal: true

module Streak_crm
  module Meetings
    module Types
      class MeetingCreateBody < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :meeting_type, -> { Streak_crm::Types::MeetingType }, optional: false, nullable: false, api_name: "meetingType"

        field :start_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "startTimestamp"

        field :duration, -> { Integer }, optional: true, nullable: false

        field :notes, -> { String }, optional: true, nullable: true

        field :task_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "taskKeys"

        field :is_draft, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isDraft"
      end
    end
  end
end
