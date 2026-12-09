# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineStageColor < Internal::Types::Model
      field :foreground_color, -> { String }, optional: false, nullable: false, api_name: "foregroundColor"

      field :background_color, -> { String }, optional: false, nullable: false, api_name: "backgroundColor"
    end
  end
end
