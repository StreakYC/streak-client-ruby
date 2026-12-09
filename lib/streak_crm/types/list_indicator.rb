# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ListIndicator
      extend Streak_crm::Internal::Types::Enum

      PIPELINE = "pipeline"
      BOX = "box"
      STAGE = "stage"
      ASSIGNED_TO = "assignedTo"
    end
  end
end
