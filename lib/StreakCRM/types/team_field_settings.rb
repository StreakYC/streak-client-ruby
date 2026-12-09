# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Custom field definitions for a team's contacts or organizations.
    class TeamFieldSettings < Internal::Types::Model
      field :fields, -> { Internal::Types::Hash[String, StreakCRM::Types::TeamField] }, optional: false, nullable: false
    end
  end
end
