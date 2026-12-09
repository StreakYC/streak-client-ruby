# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineTagSettings < Internal::Types::Model
      field :tags, -> { Internal::Types::Array[StreakCRM::Types::PipelineTagItem] }, optional: false, nullable: false
    end
  end
end
