# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Complete option list for a team dropdown field.
    class TeamDropdownSettingsUpdate < Internal::Types::Model
      field :items, -> { Internal::Types::Array[StreakCRM::Types::TeamDropdownItem] }, optional: false, nullable: false
    end
  end
end
