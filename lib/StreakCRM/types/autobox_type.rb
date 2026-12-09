# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module AutoboxType
      extend StreakCRM::Internal::Types::Enum

      CONTACT = "CONTACT"
      ORG = "ORG"
    end
  end
end
