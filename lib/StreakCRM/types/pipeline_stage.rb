# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineStage < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :color, -> { StreakCRM::Types::PipelineStageColor }, optional: false, nullable: false

      field :is_color_from_theme, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isColorFromTheme"

      field :box_count, -> { Integer }, optional: false, nullable: false, api_name: "boxCount"
    end
  end
end
