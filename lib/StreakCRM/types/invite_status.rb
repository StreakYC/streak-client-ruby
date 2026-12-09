# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module InviteStatus
      extend StreakCRM::Internal::Types::Enum

      PENDING = "Pending"
      ACCEPTED = "Accepted"
    end
  end
end
