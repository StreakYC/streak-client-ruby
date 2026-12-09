# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module ListIndicator
      extend StreakCRM::Internal::Types::Enum

      PIPELINE = "pipeline"
      BOX = "box"
      STAGE = "stage"
      ASSIGNED_TO = "assignedTo"
    end
  end
end
