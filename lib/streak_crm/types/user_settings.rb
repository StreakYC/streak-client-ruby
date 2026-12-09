# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # The current user's settings. Values are effective values: settings the user never changed report their defaults.
    class UserSettings < Internal::Types::Model
      field :streak_it, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "streakIt"

      field :list_indicator_type, -> { Internal::Types::Array[Streak_crm::Types::ListIndicator] }, optional: false, nullable: false, api_name: "listIndicatorType"

      field :pixel_tracking_default_on, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "pixelTrackingDefaultOn"

      field :snippet_auto_complete, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "snippetAutoComplete"

      field :pipeline_shared, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "pipelineShared"

      field :followed_box, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "followedBox"

      field :followed_box_stage_change, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "followedBoxStageChange"

      field :followed_box_new_comment, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "followedBoxNewComment"

      field :followed_assigned_to_me, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "followedAssignedToMe"

      field :followed_assigned_to_self, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "followedAssignedToSelf"

      field :followed_box_data_change, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "followedBoxDataChange"

      field :any_box, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "anyBox"

      field :any_box_stage_change, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "anyBoxStageChange"

      field :any_box_new_comment, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "anyBoxNewComment"

      field :any_box_data_change, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "anyBoxDataChange"

      field :new_box, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "newBox"

      field :tasks, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false

      field :tasks_completed, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "tasksCompleted"

      field :meetings, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false

      field :import_job_status, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "importJobStatus"

      field :first_tracked_thread_read, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "firstTrackedThreadRead"

      field :first_tracked_thread_click, -> { Internal::Types::Array[Streak_crm::Types::NotificationChannel] }, optional: false, nullable: false, api_name: "firstTrackedThreadClick"
    end
  end
end
