# frozen_string_literal: true

require_relative "../../../StreakCRM"

module StreakCRM
  module Boxes
    module Types
      # Field value. Omit or use null to clear the field.
      class BoxFieldUpdateBodyValue < Internal::Types::Model
        extend StreakCRM::Internal::Types::Union

        member -> { String }

        member -> { Internal::Types::Boolean }

        member -> { Float }

        member -> { Internal::Types::Array[String] }

        member -> { StreakCRM::Types::BoxFormulaInput }
      end
    end
  end
end
