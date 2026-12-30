# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AgentTriggerBoxScope
      extend Streak_crm::Internal::Types::Enum

      ASSIGNED_TO_AGENT = "ASSIGNED_TO_AGENT"
      SHARED_PIPELINES = "SHARED_PIPELINES"
      SPECIFIC_PIPELINES = "SPECIFIC_PIPELINES"
    end
  end
end
