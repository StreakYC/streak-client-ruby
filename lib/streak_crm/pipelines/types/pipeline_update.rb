# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Types
      class PipelineUpdate < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :team_key, -> { String }, optional: true, nullable: true, api_name: "teamKey"

        field :icon, -> { String }, optional: true, nullable: true

        field :name, -> { String }, optional: true, nullable: true

        field :description, -> { String }, optional: true, nullable: true

        field :sharing_restricted_to_team, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "sharingRestrictedToTeam"

        field :stage_order, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "stageOrder"

        field :stage_color_theme, -> { String }, optional: true, nullable: true, api_name: "stageColorTheme"

        field :custom_permission_sets, -> { Internal::Types::Hash[String, Streak_crm::Types::PipelinePermissionSetInput] }, optional: true, nullable: true, api_name: "customPermissionSets"

        field :default_permission_set_name, -> { String }, optional: true, nullable: true, api_name: "defaultPermissionSetName"

        field :acl_entries, -> { Internal::Types::Array[Streak_crm::Types::PipelineSharingEntryInput] }, optional: true, nullable: true, api_name: "aclEntries"
      end
    end
  end
end
