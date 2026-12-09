# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineTagItem < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :tag, -> { String }, optional: false, nullable: false
    end
  end
end
