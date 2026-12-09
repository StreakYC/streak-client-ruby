# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Options configured for a team dropdown field.
    class TeamDropdownSettings < Internal::Types::Model
      field :items, -> { Internal::Types::Array[StreakCRM::Types::TeamDropdownItem] }, optional: false, nullable: false
    end
  end
end
