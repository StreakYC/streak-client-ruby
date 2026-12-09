# frozen_string_literal: true

require_relative "../../../streak_crm"

module Streak_crm
  module Boxes
    module Types
      module ListBoxesRequestSortBy
        extend Streak_crm::Internal::Types::Enum

        LAST_UPDATED_TIMESTAMP = "lastUpdatedTimestamp"
        CREATION_TIMESTAMP = "creationTimestamp"
      end
    end
  end
end
