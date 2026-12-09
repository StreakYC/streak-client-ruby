# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A list of WebHook(s).
    class WebHookListResponse < Internal::Types::Model
      field :results, -> { Internal::Types::Array[StreakCRM::Types::WebHook] }, optional: false, nullable: false
    end
  end
end
