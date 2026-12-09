# frozen_string_literal: true

module Streak_crm
  module Tasks
    module Types
      class TaskCreateBody < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :text, -> { String }, optional: false, nullable: false

        field :due_date, -> { Integer }, optional: true, nullable: true, api_name: "dueDate"

        field :assigned_to, -> { Internal::Types::Array[Streak_crm::Types::AssigneeInput] }, optional: true, nullable: true, api_name: "assignedTo"

        field :meeting_key, -> { String }, optional: true, nullable: true, api_name: "meetingKey"

        field :is_draft, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "isDraft"

        field :team_contact_key, -> { String }, optional: true, nullable: true, api_name: "teamContactKey"

        field :draft, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
