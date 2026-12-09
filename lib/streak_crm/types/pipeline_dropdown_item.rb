# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineDropdownItem < Internal::Types::Model
      field :key, -> { String }, optional: true, nullable: true

      field :name, -> { String }, optional: false, nullable: false
    end
  end
end
