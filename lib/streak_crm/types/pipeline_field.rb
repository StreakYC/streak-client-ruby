# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineField < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { Streak_crm::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { Object }, optional: true, nullable: false, api_name: "defaultValue"

      field :last_default_value_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastDefaultValueUpdatedTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :dropdown_settings, -> { Streak_crm::Types::PipelineDropdownSettings }, optional: true, nullable: true, api_name: "dropdownSettings"

      field :tag_settings, -> { Streak_crm::Types::PipelineTagSettings }, optional: true, nullable: true, api_name: "tagSettings"

      field :ai_settings, -> { Streak_crm::Types::PipelineAiSettings }, optional: false, nullable: false, api_name: "aiSettings"
    end
  end
end
