# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Conference provider type identifier.
    class CalendarEventConferenceSolutionKey < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: true
    end
  end
end
