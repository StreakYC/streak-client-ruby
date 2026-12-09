# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Tag options in the requested order.
    class PipelineFieldTagSettingsUpdate < Internal::Types::Model
      field :tags, -> { Internal::Types::Array[StreakCRM::Types::PipelineFieldTagItemUpdate] }, optional: true, nullable: true
    end
  end
end
