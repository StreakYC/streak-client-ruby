# frozen_string_literal: true

require_relative "../../../StreakCRM"

module StreakCRM
  module Boxes
    module Types
      module ListBoxesRequestSortBy
        extend StreakCRM::Internal::Types::Enum

        LAST_UPDATED_TIMESTAMP = "lastUpdatedTimestamp"
        CREATION_TIMESTAMP = "creationTimestamp"
      end
    end
  end
end
