# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module CaseSortByOption
      extend StreakCRM::Internal::Types::Enum

      LAST_UPDATED_TIMESTAMP = "lastUpdatedTimestamp"
      CREATION_TIMESTAMP = "creationTimestamp"
    end
  end
end
