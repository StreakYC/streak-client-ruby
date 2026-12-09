# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Custom field definitions for a team's contacts or organizations.
    class TeamFieldSettings < Internal::Types::Model
      field :fields, -> { Internal::Types::Hash[String, Streak_crm::Types::TeamField] }, optional: false, nullable: false
    end
  end
end
