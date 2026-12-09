# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineDropdownItem < Internal::Types::Model
      field :key, -> { String }, optional: true, nullable: true

      field :name, -> { String }, optional: false, nullable: false
    end
  end
end
