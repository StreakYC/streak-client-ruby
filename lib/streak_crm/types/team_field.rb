# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A custom contact or organization field definition.
    class TeamField < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :key, -> { String }, optional: false, nullable: false

      field :type, -> { Streak_crm::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"

      field :last_default_value_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastDefaultValueUpdatedTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :dropdown_settings, -> { Streak_crm::Types::TeamDropdownSettings }, optional: true, nullable: true, api_name: "dropdownSettings"

      field :tag_settings, -> { Streak_crm::Types::TeamTagSettings }, optional: true, nullable: true, api_name: "tagSettings"
    end
  end
end
