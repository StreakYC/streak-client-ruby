# frozen_string_literal: true

require_relative "../../../streak_crm"

module Streak_crm
  module Agents
    module Types
      module GetAgentSessionsRequestDirection
        extend Streak_crm::Internal::Types::Enum

        OLDER = "older"
        NEWER = "newer"
      end
    end
  end
end
