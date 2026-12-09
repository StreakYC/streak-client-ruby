# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Complete custom-field replacement for team contacts or organizations.
    class TeamFieldSettingsUpdate < Internal::Types::Model
      field :fields, -> { Internal::Types::Hash[String, StreakCRM::Types::TeamFieldUpdate] }, optional: false, nullable: false
    end
  end
end
