# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Conference provider type identifier.
    class CalendarEventConferenceSolutionKey < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: true
    end
  end
end
