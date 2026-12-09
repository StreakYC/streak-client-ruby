# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Field value. Omit or use null to clear the field.
    class BoxFieldBatchUpdateBodyValue < Internal::Types::Model
      extend Streak_crm::Internal::Types::Union

      member -> { String }

      member -> { Internal::Types::Boolean }

      member -> { Float }

      member -> { Internal::Types::Array[String] }

      member -> { Streak_crm::Types::BoxFormulaInput }
    end
  end
end
