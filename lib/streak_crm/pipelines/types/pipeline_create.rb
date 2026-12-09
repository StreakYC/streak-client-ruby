# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Types
      class PipelineCreate < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :stages, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :icon, -> { String }, optional: true, nullable: true

        field :description, -> { String }, optional: true, nullable: true

        field :template_type, -> { String }, optional: true, nullable: true, api_name: "templateType"

        field :fields, -> { Internal::Types::Array[Streak_crm::Types::PipelineFieldCreate] }, optional: true, nullable: true

        field :default_permission_set_name, -> { String }, optional: true, nullable: true, api_name: "defaultPermissionSetName"

        field :sharing_restricted_to_team, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "sharingRestrictedToTeam"
      end
    end
  end
end
