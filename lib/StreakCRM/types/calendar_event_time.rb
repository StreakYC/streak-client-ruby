# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # An all-day date or timed event timestamp. Exactly one field is supplied.
    class CalendarEventTime < Internal::Types::Model
      field :date, -> { String }, optional: true, nullable: true

      field :date_time, -> { String }, optional: true, nullable: true, api_name: "dateTime"
    end
  end
end
