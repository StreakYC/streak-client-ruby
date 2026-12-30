# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A message, reasoning entry or tool call in the session transcript.
    class AgentSessionTranscriptEntry < Internal::Types::Model
      extend Streak_crm::Internal::Types::Union

      discriminant :type

      member -> { Streak_crm::Types::AgentSessionTranscriptReasoning }, key: "REASONING"

      member -> { Streak_crm::Types::AgentSessionTranscriptMessage }, key: "AGENT_MESSAGE"

      member -> { Streak_crm::Types::AgentSessionTranscriptToolCall }, key: "TOOL_CALL"
    end
  end
end
