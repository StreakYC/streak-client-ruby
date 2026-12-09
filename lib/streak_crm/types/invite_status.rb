# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module InviteStatus
      extend Streak_crm::Internal::Types::Enum

      PENDING = "Pending"
      ACCEPTED = "Accepted"
    end
  end
end
