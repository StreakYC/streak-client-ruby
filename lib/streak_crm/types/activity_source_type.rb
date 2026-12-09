# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ActivitySourceType
      extend Streak_crm::Internal::Types::Enum

      HUMAN = "HUMAN"
      SYSTEM_ONBOARDING = "SYSTEM_ONBOARDING"
      AI_PIPELINE_CREATOR = "AI_PIPELINE_CREATOR"
      TEMPLATE = "TEMPLATE"
      EMAIL_AI = "EMAIL_AI"
    end
  end
end
