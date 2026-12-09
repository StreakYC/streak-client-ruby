# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A text string, dropdown string key, checkbox boolean, date in epoch milliseconds, array of tag or linked record
    # keys, or formula result object.
    class BoxFieldValue < Internal::Types::Model
      extend Streak_crm::Internal::Types::Union

      member -> { String }

      member -> { Internal::Types::Boolean }

      member -> { Integer }

      member -> { Internal::Types::Array[String] }

      member -> { Streak_crm::Types::BoxFormulaField }
    end
  end
end
