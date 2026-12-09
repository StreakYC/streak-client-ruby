# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A file attached to a box.
    class File < Internal::Types::Model
      field :file_type, -> { String }, optional: true, nullable: true, api_name: "fileType"

      field :file_owner, -> { String }, optional: true, nullable: true, api_name: "fileOwner"

      field :creation_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :size, -> { String }, optional: true, nullable: true

      field :mime_type, -> { String }, optional: true, nullable: true, api_name: "mimeType"

      field :file_name, -> { String }, optional: true, nullable: true, api_name: "fileName"

      field :main_file_name, -> { String }, optional: true, nullable: true, api_name: "mainFileName"

      field :direct_url, -> { String }, optional: true, nullable: true, api_name: "directUrl"

      field :drive_url, -> { String }, optional: true, nullable: true, api_name: "driveUrl"

      field :drive_file_id, -> { String }, optional: true, nullable: true, api_name: "driveFileId"

      field :drive_icon_url, -> { String }, optional: true, nullable: true, api_name: "driveIconUrl"

      field :drive_owner_id, -> { String }, optional: true, nullable: true, api_name: "driveOwnerId"

      field :drive_box_key, -> { String }, optional: true, nullable: true, api_name: "driveBoxKey"

      field :is_current_user_owner_in_drive, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isCurrentUserOwnerInDrive"

      field :key, -> { String }, optional: false, nullable: false

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :gmail_api_file_id, -> { String }, optional: true, nullable: true, api_name: "gmailAPIFileId"

      field :gmail_message_id, -> { String }, optional: true, nullable: true, api_name: "gmailMessageId"
    end
  end
end
