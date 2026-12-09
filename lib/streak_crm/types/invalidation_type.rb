# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module InvalidationType
      extend Streak_crm::Internal::Types::Enum

      REJECT = "REJECT"
      WARN = "WARN"
    end
  end
end
