# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelinePermissionInput < Internal::Types::Model
      field :entity_type, -> { String }, optional: false, nullable: false, api_name: "entityType"

      field :action, -> { StreakCRM::Types::Action }, optional: false, nullable: false

      field :conditional_check, -> { StreakCRM::Types::PipelineConditionalCheck }, optional: false, nullable: false, api_name: "conditionalCheck"

      field :params, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true
    end
  end
end
