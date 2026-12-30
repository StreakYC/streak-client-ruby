# frozen_string_literal: true

module Streak_crm
  module Agents
    module Types
      class GetSessionRequest < Internal::Types::Model
        field :session_id, -> { String }, optional: false, nullable: false, api_name: "sessionId"
      end
    end
  end
end
