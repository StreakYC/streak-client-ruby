# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A tool call and its result, if recorded.
    class AgentSessionTranscriptToolCall < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :timestamp, -> { Integer }, optional: true, nullable: true

      field :name, -> { String }, optional: false, nullable: false

      field :input, -> { String }, optional: true, nullable: true

      field :output, -> { String }, optional: true, nullable: true

      field :status, -> { Streak_crm::Types::ToolCallStatus }, optional: false, nullable: false

      field :exit_code, -> { Integer }, optional: true, nullable: true, api_name: "exitCode"

      field :duration_ms, -> { Integer }, optional: true, nullable: true, api_name: "durationMs"
    end
  end
end
