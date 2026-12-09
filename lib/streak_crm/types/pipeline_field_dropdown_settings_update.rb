# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Dropdown options in the requested order.
    class PipelineFieldDropdownSettingsUpdate < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Streak_crm::Types::PipelineFieldDropdownItemUpdate] }, optional: true, nullable: true
    end
  end
end
