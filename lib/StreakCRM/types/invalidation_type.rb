# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module InvalidationType
      extend StreakCRM::Internal::Types::Enum

      REJECT = "REJECT"
      WARN = "WARN"
    end
  end
end
