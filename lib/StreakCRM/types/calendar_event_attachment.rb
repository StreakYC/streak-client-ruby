# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A file attached to a Google Calendar event.
    class CalendarEventAttachment < Internal::Types::Model
      field :file_id, -> { String }, optional: true, nullable: true, api_name: "fileId"

      field :file_url, -> { String }, optional: true, nullable: true, api_name: "fileUrl"

      field :icon_link, -> { String }, optional: true, nullable: true, api_name: "iconLink"

      field :mime_type, -> { String }, optional: true, nullable: true, api_name: "mimeType"

      field :title, -> { String }, optional: true, nullable: true
    end
  end
end
