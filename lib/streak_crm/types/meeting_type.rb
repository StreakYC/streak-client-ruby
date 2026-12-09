# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module MeetingType
      extend Streak_crm::Internal::Types::Enum

      CALL_LOG = "CALL_LOG"
      MEETING_NOTES = "MEETING_NOTES"
    end
  end
end
