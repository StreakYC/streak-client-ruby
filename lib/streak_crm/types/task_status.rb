# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module TaskStatus
      extend Streak_crm::Internal::Types::Enum

      NOT_DONE = "NOT_DONE"
      DONE = "DONE"
    end
  end
end
