# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Material Symbols icon name.
    class ColoredIconBodyIcon < Internal::Types::Model
      extend Streak_crm::Internal::Types::Union

      member -> { String }

      member -> { Internal::Types::Hash[String, Object] }
    end
  end
end
