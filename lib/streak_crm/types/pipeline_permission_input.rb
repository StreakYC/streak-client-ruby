# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelinePermissionInput < Internal::Types::Model
      field :entity_type, -> { String }, optional: false, nullable: false, api_name: "entityType"

      field :action, -> { Streak_crm::Types::Action }, optional: false, nullable: false

      field :conditional_check, -> { Streak_crm::Types::PipelineConditionalCheck }, optional: false, nullable: false, api_name: "conditionalCheck"

      field :params, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true
    end
  end
end
