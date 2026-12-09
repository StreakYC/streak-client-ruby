# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module MeetingType
      extend StreakCRM::Internal::Types::Enum

      CALL_LOG = "CALL_LOG"
      MEETING_NOTES = "MEETING_NOTES"
    end
  end
end
