# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineAiSettings < Internal::Types::Model
      field :prompt, -> { String }, optional: false, nullable: false

      field :source, -> { StreakCRM::Types::PipelineAutofillSource }, optional: false, nullable: false
    end
  end
end
