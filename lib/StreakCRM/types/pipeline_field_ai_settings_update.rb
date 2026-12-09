# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Changes to AI settings.
    class PipelineFieldAiSettingsUpdate < Internal::Types::Model
      field :prompt, -> { String }, optional: true, nullable: true

      field :source, -> { String }, optional: true, nullable: true
    end
  end
end
