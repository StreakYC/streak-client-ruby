# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # An existing or new dropdown option.
    class PipelineFieldDropdownItemUpdate < Internal::Types::Model
      field :key, -> { String }, optional: true, nullable: true

      field :name, -> { String }, optional: true, nullable: true
    end
  end
end
