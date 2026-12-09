# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Changes to AI settings.
    class PipelineFieldAiSettingsUpdate < Internal::Types::Model
      field :prompt, -> { String }, optional: true, nullable: true

      field :source, -> { String }, optional: true, nullable: true
    end
  end
end
