# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Dropdown options in the requested order.
    class PipelineFieldDropdownSettingsUpdate < Internal::Types::Model
      field :items, -> { Internal::Types::Array[StreakCRM::Types::PipelineFieldDropdownItemUpdate] }, optional: true, nullable: true
    end
  end
end
