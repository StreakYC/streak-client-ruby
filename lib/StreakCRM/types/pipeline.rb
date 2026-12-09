# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class Pipeline < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :team_key, -> { String }, optional: true, nullable: true, api_name: "teamKey"

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :name, -> { String }, optional: false, nullable: false

      field :icon, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: true

      field :sharing_restricted_to_team, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "sharingRestrictedToTeam"

      field :fields, -> { Internal::Types::Array[StreakCRM::Types::PipelineField] }, optional: false, nullable: false

      field :stages, -> { Internal::Types::Hash[String, StreakCRM::Types::PipelineStage] }, optional: false, nullable: false

      field :stage_order, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "stageOrder"

      field :stage_color_theme, -> { StreakCRM::Types::WorkflowTheme }, optional: false, nullable: false, api_name: "stageColorTheme"

      field :creation_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastUpdatedTimestamp"

      field :formulas_last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "formulasLastUpdatedTimestamp"

      field :custom_permission_sets, -> { Internal::Types::Hash[String, StreakCRM::Types::PipelinePermissionSet] }, optional: false, nullable: false, api_name: "customPermissionSets"

      field :default_permission_set_name, -> { String }, optional: false, nullable: false, api_name: "defaultPermissionSetName"

      field :acl_entries, -> { Internal::Types::Array[StreakCRM::Types::PipelineSharingEntry] }, optional: false, nullable: false, api_name: "aclEntries"

      field :creation_source_type, -> { StreakCRM::Types::ActivitySourceType }, optional: false, nullable: false, api_name: "creationSourceType"

      field :box_count, -> { Integer }, optional: false, nullable: false, api_name: "boxCount"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"
    end
  end
end
