# frozen_string_literal: true

module StreakCRM
  module Meetings
    module Types
      class DeleteMeetingRequest < Internal::Types::Model
        field :meeting_key, -> { String }, optional: false, nullable: false, api_name: "meetingKey"
      end
    end
  end
end
