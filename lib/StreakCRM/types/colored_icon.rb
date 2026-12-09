# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # An icon with foreground and background colors.
    class ColoredIcon < Internal::Types::Model
      field :icon, -> { StreakCRM::Types::ColoredIconName }, optional: false, nullable: false

      field :foreground_color, -> { String }, optional: false, nullable: false, api_name: "foregroundColor"

      field :background_color, -> { String }, optional: false, nullable: false, api_name: "backgroundColor"
    end
  end
end
