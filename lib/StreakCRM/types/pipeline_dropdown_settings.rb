# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineDropdownSettings < Internal::Types::Model
      field :items, -> { Internal::Types::Array[StreakCRM::Types::PipelineDropdownItem] }, optional: false, nullable: false
    end
  end
end
