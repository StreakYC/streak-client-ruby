# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineDropdownSettings < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Streak_crm::Types::PipelineDropdownItem] }, optional: false, nullable: false
    end
  end
end
