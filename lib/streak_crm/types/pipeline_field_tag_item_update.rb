# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An existing or new tag option.
    class PipelineFieldTagItemUpdate < Internal::Types::Model
      field :key, -> { String }, optional: true, nullable: true

      field :tag, -> { String }, optional: true, nullable: true
    end
  end
end
