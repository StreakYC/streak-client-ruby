# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Material Symbols icon name.
    class ColoredIconBodyIcon < Internal::Types::Model
      extend StreakCRM::Internal::Types::Union

      member -> { String }

      member -> { Internal::Types::Hash[String, Object] }
    end
  end
end
