# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A page of sessions in the requested order.
    class AgentSessionList < Internal::Types::Model
      field :results, -> { Internal::Types::Array[Streak_crm::Types::AgentSession] }, optional: false, nullable: false

      field :has_next_page, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "hasNextPage"

      field :next_cursor, -> { String }, optional: true, nullable: true, api_name: "nextCursor"

      field :previous_cursor, -> { String }, optional: true, nullable: true, api_name: "previousCursor"
    end
  end
end
