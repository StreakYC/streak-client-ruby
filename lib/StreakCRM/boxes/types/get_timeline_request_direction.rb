# frozen_string_literal: true

require_relative "../../../StreakCRM"

module StreakCRM
  module Boxes
    module Types
      module GetTimelineRequestDirection
        extend StreakCRM::Internal::Types::Enum

        DESCENDING = "Descending"
        ASCENDING = "Ascending"
      end
    end
  end
end
