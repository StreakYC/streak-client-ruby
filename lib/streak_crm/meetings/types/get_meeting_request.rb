# frozen_string_literal: true

module Streak_crm
  module Meetings
    module Types
      class GetMeetingRequest < Internal::Types::Model
        field :meeting_key, -> { String }, optional: false, nullable: false, api_name: "meetingKey"
      end
    end
  end
end
