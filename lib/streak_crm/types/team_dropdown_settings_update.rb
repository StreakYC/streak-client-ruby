# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Complete option list for a team dropdown field.
    class TeamDropdownSettingsUpdate < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Streak_crm::Types::TeamDropdownItem] }, optional: false, nullable: false
    end
  end
end
