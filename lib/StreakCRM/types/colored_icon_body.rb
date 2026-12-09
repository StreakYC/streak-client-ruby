# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A complete avatar icon. All three fields are required.
    class ColoredIconBody < Internal::Types::Model
      field :icon, -> { StreakCRM::Types::ColoredIconBodyIcon }, optional: false, nullable: false

      field :foreground_color, -> { String }, optional: false, nullable: false, api_name: "foregroundColor"

      field :background_color, -> { String }, optional: false, nullable: false, api_name: "backgroundColor"
    end
  end
end
