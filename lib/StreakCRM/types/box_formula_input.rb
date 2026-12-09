# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Formula override for this box.
    class BoxFormulaInput < Internal::Types::Model
      field :formula, -> { String }, optional: true, nullable: true
    end
  end
end
