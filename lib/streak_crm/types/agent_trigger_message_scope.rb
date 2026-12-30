# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AgentTriggerMessageScope
      extend Streak_crm::Internal::Types::Enum

      ALL = "ALL"
      RECEIVED = "RECEIVED"
      SENT = "SENT"
    end
  end
end
