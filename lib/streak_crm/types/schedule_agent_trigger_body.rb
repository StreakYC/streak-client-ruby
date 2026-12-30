# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Runs when the rrule comes due, evaluated in the agent creator's timezone, at most hourly.
    class ScheduleAgentTriggerBody < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: true

      field :rrule, -> { String }, optional: false, nullable: false
    end
  end
end
