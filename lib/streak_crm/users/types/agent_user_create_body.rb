# frozen_string_literal: true

module Streak_crm
  module Users
    module Types
      class AgentUserCreateBody < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :name, -> { String }, optional: false, nullable: false

        field :playbook, -> { String }, optional: false, nullable: false

        field :assignment_mode, -> { String }, optional: true, nullable: true, api_name: "assignmentMode"

        field :status, -> { String }, optional: true, nullable: true

        field :avatar_icon, -> { Streak_crm::Types::ColoredIconBody }, optional: true, nullable: true, api_name: "avatarIcon"

        field :triggers, -> { Internal::Types::Array[Streak_crm::Types::AgentTriggerBody] }, optional: true, nullable: true
      end
    end
  end
end
