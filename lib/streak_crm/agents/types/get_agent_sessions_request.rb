# frozen_string_literal: true

module Streak_crm
  module Agents
    module Types
      class GetAgentSessionsRequest < Internal::Types::Model
        field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

        field :direction, -> { Streak_crm::Agents::Types::GetAgentSessionsRequestDirection }, optional: true, nullable: true

        field :start, -> { Integer }, optional: true, nullable: false

        field :trigger_kinds, -> { String }, optional: true, nullable: true, api_name: "triggerKinds"

        field :cursor, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
