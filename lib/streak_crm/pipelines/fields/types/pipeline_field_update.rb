# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Fields
      module Types
        class PipelineFieldUpdate < Internal::Types::Model
          field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

          field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"

          field :add_only, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "addOnly"

          field :name, -> { String }, optional: true, nullable: true

          field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"

          field :dropdown_settings, -> { Streak_crm::Types::PipelineFieldDropdownSettingsUpdate }, optional: true, nullable: true, api_name: "dropdownSettings"

          field :tag_settings, -> { Streak_crm::Types::PipelineFieldTagSettingsUpdate }, optional: true, nullable: true, api_name: "tagSettings"

          field :ai_settings, -> { Streak_crm::Types::PipelineFieldAiSettingsUpdate }, optional: true, nullable: true, api_name: "aiSettings"
        end
      end
    end
  end
end
