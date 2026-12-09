# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module EmailSharing
      extend StreakCRM::Internal::Types::Enum

      NONE = "None"
      EXISTENCE = "Existence"
    end
  end
end
