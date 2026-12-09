# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineAiSettings < Internal::Types::Model
      field :prompt, -> { String }, optional: false, nullable: false

      field :source, -> { Streak_crm::Types::PipelineAutofillSource }, optional: false, nullable: false
    end
  end
end
