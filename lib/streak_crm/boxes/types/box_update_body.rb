# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class BoxUpdateBody < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :override_validator, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "overrideValidator"

        field :notes, -> { String }, optional: true, nullable: true

        field :stage_key, -> { String }, optional: true, nullable: true, api_name: "stageKey"

        field :fields, -> { Internal::Types::Hash[String, Streak_crm::Types::BoxFieldInput] }, optional: true, nullable: true

        field :assigned_to_sharing_entries, -> { Internal::Types::Array[Streak_crm::Types::AssigneeInput] }, optional: true, nullable: true, api_name: "assignedToSharingEntries"

        field :linked_box_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "linkedBoxKeys"

        field :follower_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "followerKeys"

        field :contacts, -> { Internal::Types::Array[Streak_crm::Types::BoxContactLinkBody] }, optional: true, nullable: true

        field :organizations, -> { Internal::Types::Array[Streak_crm::Types::BoxOrganizationLinkBody] }, optional: true, nullable: true

        field :name, -> { String }, optional: true, nullable: true

        field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"
      end
    end
  end
end
