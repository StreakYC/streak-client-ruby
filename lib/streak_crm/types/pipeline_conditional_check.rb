# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module PipelineConditionalCheck
      extend Streak_crm::Internal::Types::Enum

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
