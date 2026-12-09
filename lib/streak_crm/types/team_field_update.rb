# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Custom field definition in a complete team directory-field replacement.
    class TeamFieldUpdate < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :key, -> { String }, optional: true, nullable: true

      field :type, -> { Streak_crm::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"

      field :last_default_value_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastDefaultValueUpdatedTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :dropdown_settings, -> { Streak_crm::Types::TeamDropdownSettingsUpdate }, optional: true, nullable: true, api_name: "dropdownSettings"

      field :tag_settings, -> { Streak_crm::Types::TeamTagSettingsUpdate }, optional: true, nullable: true, api_name: "tagSettings"
    end
  end
end
