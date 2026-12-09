# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A custom field key and its current value.
    class BoxField < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :value, -> { StreakCRM::Types::BoxFieldValue }, optional: true, nullable: true
    end
  end
end
