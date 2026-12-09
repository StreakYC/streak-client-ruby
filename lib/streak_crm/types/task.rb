# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Task attached to a box, including assignment, due date, status, and suggested actions.
    class Task < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :creator, -> { Streak_crm::Types::UserBrief }, optional: false, nullable: false

      field :assigned_to, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false, api_name: "assignedTo"

      field :creation_date, -> { Integer }, optional: false, nullable: false, api_name: "creationDate"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"

      field :last_status_change_date, -> { Integer }, optional: false, nullable: false, api_name: "lastStatusChangeDate"

      field :due_date, -> { Integer }, optional: true, nullable: true, api_name: "dueDate"

      field :text, -> { String }, optional: false, nullable: false

      field :actions, -> { Internal::Types::Array[Streak_crm::Types::TaskAction] }, optional: true, nullable: true

      field :status, -> { Streak_crm::Types::TaskStatus }, optional: false, nullable: false

      field :reminder_status, -> { Streak_crm::Types::ReminderStatus }, optional: false, nullable: false, api_name: "reminderStatus"

      field :meeting_key, -> { String }, optional: true, nullable: true, api_name: "meetingKey"
    end
  end
end
