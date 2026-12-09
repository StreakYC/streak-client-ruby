# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # One option in a team dropdown field.
    class TeamDropdownItem < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false
    end
  end
end
