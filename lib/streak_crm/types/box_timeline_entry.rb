# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # One timeline item, with its type identifying the entity in obj.
    class BoxTimelineEntry < Internal::Types::Model
      extend Streak_crm::Internal::Types::Union

      discriminant :type

      member -> { Streak_crm::Types::MeetingTimelineEntry }, key: "MEETING"

      member -> { Streak_crm::Types::CalendarEventTimelineEntry }, key: "CALENDAR_EVENT"

      member -> { Streak_crm::Types::CommentTimelineEntry }, key: "COMMENT"

      member -> { Streak_crm::Types::FileTimelineEntry }, key: "FILE"

      member -> { Streak_crm::Types::ThreadTimelineEntry }, key: "THREAD"

      member -> { Streak_crm::Types::HangoutsChatTimelineEntry }, key: "HANGOUTS_CHAT"

      member -> { Streak_crm::Types::NewsfeedTimelineEntry }, key: "NEWSFEED_ENTRY"

      member -> { Streak_crm::Types::AgentRunTimelineEntry }, key: "AGENT_RUN"

      member -> { Streak_crm::Types::SharedDraftTimelineEntry }, key: "SHARED_DRAFT"

      member -> { Streak_crm::Types::SharedCalendarEventTimelineEntry }, key: "SHARED_CALENDAR_EVENT"
    end
  end
end
