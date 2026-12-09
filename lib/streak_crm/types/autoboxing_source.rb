# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AutoboxingSource
      extend Streak_crm::Internal::Types::Enum

      AUTOBOXING = "AUTOBOXING"
      EMAIL_FILTER = "EMAIL_FILTER"
      FLOW = "FLOW"
    end
  end
end
