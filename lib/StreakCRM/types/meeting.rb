# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A call log or meeting note attached to a box.
    class Meeting < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :is_draft, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isDraft"

      field :task_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "taskKeys"

      field :creation_date, -> { Integer }, optional: false, nullable: false, api_name: "creationDate"

      field :meeting_type, -> { StreakCRM::Types::MeetingType }, optional: false, nullable: false, api_name: "meetingType"

      field :start_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "startTimestamp"

      field :duration, -> { Integer }, optional: false, nullable: false

      field :notes, -> { String }, optional: false, nullable: false

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"
    end
  end
end
