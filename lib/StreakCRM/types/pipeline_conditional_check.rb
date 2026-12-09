# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module PipelineConditionalCheck
      extend StreakCRM::Internal::Types::Enum

      NONE = "NONE"
      ASSIGNED_TO = "ASSIGNED_TO"
      FIELD_COMPARISON = "FIELD_COMPARISON"
      STAGE = "STAGE"
      CREATOR = "CREATOR"
      BOX_UPDATE = "BOX_UPDATE"
      BOX_VIEW = "BOX_VIEW"
      UNARCHIVED = "UNARCHIVED"
    end
  end
end
