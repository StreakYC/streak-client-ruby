# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineField < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { StreakCRM::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { Object }, optional: true, nullable: false, api_name: "defaultValue"

      field :last_default_value_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastDefaultValueUpdatedTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :dropdown_settings, -> { StreakCRM::Types::PipelineDropdownSettings }, optional: true, nullable: true, api_name: "dropdownSettings"

      field :tag_settings, -> { StreakCRM::Types::PipelineTagSettings }, optional: true, nullable: true, api_name: "tagSettings"

      field :ai_settings, -> { StreakCRM::Types::PipelineAiSettings }, optional: false, nullable: false, api_name: "aiSettings"
    end
  end
end
