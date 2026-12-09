# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module PipelineAutofillSource
      extend Streak_crm::Internal::Types::Enum

      BOX_TIMELINE = "BOX_TIMELINE"
      WEB_CRAWLING = "WEB_CRAWLING"
    end
  end
end
