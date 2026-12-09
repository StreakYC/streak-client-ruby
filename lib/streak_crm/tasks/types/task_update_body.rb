# frozen_string_literal: true

module Streak_crm
  module Tasks
    module Types
      class TaskUpdateBody < Internal::Types::Model
        field :task_key, -> { String }, optional: false, nullable: false, api_name: "taskKey"

        field :text, -> { String }, optional: true, nullable: true

        field :due_date, -> { Integer }, optional: true, nullable: true, api_name: "dueDate"

        field :status, -> { String }, optional: true, nullable: true

        field :assigned_to, -> { Internal::Types::Array[Streak_crm::Types::AssigneeInput] }, optional: true, nullable: true, api_name: "assignedTo"

        field :meeting_key, -> { String }, optional: true, nullable: true, api_name: "meetingKey"

        field :is_draft, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "isDraft"

        field :draft, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
