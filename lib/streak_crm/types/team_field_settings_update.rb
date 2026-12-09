# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Complete custom-field replacement for team contacts or organizations.
    class TeamFieldSettingsUpdate < Internal::Types::Model
      field :fields, -> { Internal::Types::Hash[String, Streak_crm::Types::TeamFieldUpdate] }, optional: false, nullable: false
    end
  end
end
