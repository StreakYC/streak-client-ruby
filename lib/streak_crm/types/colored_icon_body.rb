# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A complete avatar icon. All three fields are required.
    class ColoredIconBody < Internal::Types::Model
      field :icon, -> { Streak_crm::Types::ColoredIconBodyIcon }, optional: false, nullable: false

      field :foreground_color, -> { String }, optional: false, nullable: false, api_name: "foregroundColor"

      field :background_color, -> { String }, optional: false, nullable: false, api_name: "backgroundColor"
    end
  end
end
