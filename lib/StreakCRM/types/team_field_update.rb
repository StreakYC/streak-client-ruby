# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Custom field definition in a complete team directory-field replacement.
    class TeamFieldUpdate < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :key, -> { String }, optional: true, nullable: true

      field :type, -> { StreakCRM::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"

      field :last_default_value_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastDefaultValueUpdatedTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :dropdown_settings, -> { StreakCRM::Types::TeamDropdownSettingsUpdate }, optional: true, nullable: true, api_name: "dropdownSettings"

      field :tag_settings, -> { StreakCRM::Types::TeamTagSettingsUpdate }, optional: true, nullable: true, api_name: "tagSettings"
    end
  end
end
