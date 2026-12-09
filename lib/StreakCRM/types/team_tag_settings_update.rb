# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Complete tag list for a team tag field.
    class TeamTagSettingsUpdate < Internal::Types::Model
      field :tags, -> { Internal::Types::Array[StreakCRM::Types::TeamTagItem] }, optional: false, nullable: false
    end
  end
end
