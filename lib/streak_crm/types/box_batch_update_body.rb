# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A box key and the changes to apply to that box.
    class BoxBatchUpdateBody < Internal::Types::Model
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

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"
    end
  end
end
