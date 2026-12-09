# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # One option in a team dropdown field.
    class TeamDropdownItem < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false
    end
  end
end
