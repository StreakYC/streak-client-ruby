# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Tag options in the requested order.
    class PipelineFieldTagSettingsUpdate < Internal::Types::Model
      field :tags, -> { Internal::Types::Array[Streak_crm::Types::PipelineFieldTagItemUpdate] }, optional: true, nullable: true
    end
  end
end
