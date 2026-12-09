# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Complete tag list for a team tag field.
    class TeamTagSettingsUpdate < Internal::Types::Model
      field :tags, -> { Internal::Types::Array[Streak_crm::Types::TeamTagItem] }, optional: false, nullable: false
    end
  end
end
