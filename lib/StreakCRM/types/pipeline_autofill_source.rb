# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module PipelineAutofillSource
      extend StreakCRM::Internal::Types::Enum

      BOX_TIMELINE = "BOX_TIMELINE"
      WEB_CRAWLING = "WEB_CRAWLING"
    end
  end
end
