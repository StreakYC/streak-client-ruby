# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # One timeline item, with its type identifying the entity in obj.
    class BoxTimelineEntry < Internal::Types::Model
      extend StreakCRM::Internal::Types::Union

      discriminant :type

      member -> { StreakCRM::Types::MeetingTimelineEntry }, key: "MEETING"

      member -> { StreakCRM::Types::CalendarEventTimelineEntry }, key: "CALENDAR_EVENT"

      member -> { StreakCRM::Types::CommentTimelineEntry }, key: "COMMENT"

      member -> { StreakCRM::Types::FileTimelineEntry }, key: "FILE"

      member -> { StreakCRM::Types::ThreadTimelineEntry }, key: "THREAD"

      member -> { StreakCRM::Types::HangoutsChatTimelineEntry }, key: "HANGOUTS_CHAT"

      member -> { StreakCRM::Types::NewsfeedTimelineEntry }, key: "NEWSFEED_ENTRY"

      member -> { StreakCRM::Types::AgentRunTimelineEntry }, key: "AGENT_RUN"

      member -> { StreakCRM::Types::SharedDraftTimelineEntry }, key: "SHARED_DRAFT"

      member -> { StreakCRM::Types::SharedCalendarEventTimelineEntry }, key: "SHARED_CALENDAR_EVENT"
    end
  end
end
