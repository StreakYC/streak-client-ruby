# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module AutoboxingSource
      extend StreakCRM::Internal::Types::Enum

      AUTOBOXING = "AUTOBOXING"
      EMAIL_FILTER = "EMAIL_FILTER"
      FLOW = "FLOW"
    end
  end
end
