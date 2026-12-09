# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineTagSettings < Internal::Types::Model
      field :tags, -> { Internal::Types::Array[Streak_crm::Types::PipelineTagItem] }, optional: false, nullable: false
    end
  end
end
