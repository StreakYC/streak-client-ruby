# frozen_string_literal: true

require_relative "../../../streak_crm"

module Streak_crm
  module Boxes
    module Types
      module GetTimelineRequestDirection
        extend Streak_crm::Internal::Types::Enum

        DESCENDING = "Descending"
        ASCENDING = "Ascending"
      end
    end
  end
end
