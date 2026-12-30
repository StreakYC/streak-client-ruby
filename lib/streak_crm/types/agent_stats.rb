# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Rollup of one agent user's configuration and recent activity on a team.
    class AgentStats < Internal::Types::Model
      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :status, -> { Streak_crm::Types::AgentStatus }, optional: false, nullable: false

      field :creator_key, -> { String }, optional: false, nullable: false, api_name: "creatorKey"

      field :assigned_box_count, -> { Integer }, optional: false, nullable: false, api_name: "assignedBoxCount"

      field :session_count, -> { Integer }, optional: false, nullable: false, api_name: "sessionCount"

      field :daily_session_counts, -> { Internal::Types::Array[Streak_crm::Types::AgentDailySessionCount] }, optional: false, nullable: false, api_name: "dailySessionCounts"

      field :most_recent_session_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "mostRecentSessionTimestamp"
    end
  end
end
