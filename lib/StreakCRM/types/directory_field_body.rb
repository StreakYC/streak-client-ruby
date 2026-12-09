# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A complete custom field definition for team contacts or organizations.
    class DirectoryFieldBody < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { StreakCRM::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"

      field :dropdown_settings, -> { StreakCRM::Types::TeamDropdownSettingsUpdate }, optional: true, nullable: true, api_name: "dropdownSettings"

      field :tag_settings, -> { StreakCRM::Types::TeamTagSettingsUpdate }, optional: true, nullable: true, api_name: "tagSettings"
    end
  end
end
