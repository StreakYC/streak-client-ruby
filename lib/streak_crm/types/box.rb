# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A box in a Streak pipeline, including its fields, linked records and activity statistics.
    class Box < Internal::Types::Model
      field :last_saved_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSavedTimestamp"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

      field :creator_key, -> { String }, optional: true, nullable: true, api_name: "creatorKey"

      field :creation_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :last_email_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastEmailUpdatedTimestamp"

      field :last_stage_change_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastStageChangeTimestamp"

      field :last_comment_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastCommentTimestamp"

      field :last_email_from, -> { String }, optional: true, nullable: true, api_name: "lastEmailFrom"

      field :first_email_from, -> { String }, optional: true, nullable: true, api_name: "firstEmailFrom"

      field :total_number_of_emails, -> { Integer }, optional: false, nullable: false, api_name: "totalNumberOfEmails"

      field :total_number_of_sent_emails, -> { Integer }, optional: false, nullable: false, api_name: "totalNumberOfSentEmails"

      field :total_number_of_last_sent_email_views, -> { Integer }, optional: false, nullable: false, api_name: "totalNumberOfLastSentEmailViews"

      field :total_number_of_last_sent_email_links_clicks, -> { Integer }, optional: false, nullable: false, api_name: "totalNumberOfLastSentEmailLinksClicks"

      field :total_number_of_sent_emails_views, -> { Integer }, optional: false, nullable: false, api_name: "totalNumberOfSentEmailsViews"

      field :total_number_of_received_emails, -> { Integer }, optional: false, nullable: false, api_name: "totalNumberOfReceivedEmails"

      field :first_email_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstEmailTimestamp"

      field :first_email_sent_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstEmailSentTimestamp"

      field :first_email_received_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstEmailReceivedTimestamp"

      field :last_email_sent_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastEmailSentTimestamp"

      field :last_email_received_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastEmailReceivedTimestamp"

      field :name, -> { String }, optional: true, nullable: true

      field :notes, -> { String }, optional: true, nullable: true

      field :summary_snippet, -> { String }, optional: true, nullable: true, api_name: "summarySnippet"

      field :assigned_to_sharing_entries, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false, api_name: "assignedToSharingEntries"

      field :creator_sharing_entry, -> { Streak_crm::Types::UserBrief }, optional: true, nullable: true, api_name: "creatorSharingEntry"

      field :follower_sharing_entries, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false, api_name: "followerSharingEntries"

      field :stage_key, -> { String }, optional: true, nullable: true, api_name: "stageKey"

      field :follower_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "followerKeys"

      field :linked_box_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "linkedBoxKeys"

      field :contacts, -> { Internal::Types::Array[Streak_crm::Types::BoxContactsItem] }, optional: true, nullable: true

      field :organizations, -> { Internal::Types::Array[Streak_crm::Types::BoxOrganizationsItem] }, optional: true, nullable: true

      field :email_addresses_auto_extracted, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailAddressesAutoExtracted"

      field :email_addresses_blacklist, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailAddressesBlacklist"

      field :email_addresses, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "emailAddresses"

      field :task_complete_count, -> { Integer }, optional: false, nullable: false, api_name: "taskCompleteCount"

      field :task_incomplete_count, -> { Integer }, optional: false, nullable: false, api_name: "taskIncompleteCount"

      field :task_overdue_count, -> { Integer }, optional: false, nullable: false, api_name: "taskOverdueCount"

      field :task_assignee_key_set, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "taskAssigneeKeySet"

      field :soonest_task_due_date, -> { Integer }, optional: true, nullable: true, api_name: "soonestTaskDueDate"

      field :earliest_overdue_task_due_date, -> { Integer }, optional: true, nullable: true, api_name: "earliestOverdueTaskDueDate"

      field :overdue_task_assignee_key_set, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "overdueTaskAssigneeKeySet"

      field :incomplete_task_assignee_key_set, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "incompleteTaskAssigneeKeySet"

      field :task_assignee_sharing_entry_set, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false, api_name: "taskAssigneeSharingEntrySet"

      field :overdue_task_assignee_sharing_entry_set, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false, api_name: "overdueTaskAssigneeSharingEntrySet"

      field :incomplete_task_assignee_sharing_entry_set, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false, api_name: "incompleteTaskAssigneeSharingEntrySet"

      field :task_percentage_complete, -> { Float }, optional: false, nullable: false, api_name: "taskPercentageComplete"

      field :task_total, -> { Integer }, optional: false, nullable: false, api_name: "taskTotal"

      field :creation_source_type, -> { String }, optional: true, nullable: true, api_name: "creationSourceType"

      field :call_log_count, -> { Integer }, optional: false, nullable: false, api_name: "callLogCount"

      field :meeting_notes_count, -> { Integer }, optional: false, nullable: false, api_name: "meetingNotesCount"

      field :most_recent_call_log_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "mostRecentCallLogTimestamp"

      field :most_recent_meeting_notes_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "mostRecentMeetingNotesTimestamp"

      field :event_count, -> { Integer }, optional: false, nullable: false, api_name: "eventCount"

      field :first_event_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstEventTimestamp"

      field :last_event_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastEventTimestamp"

      field :next_event_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "nextEventTimestamp"

      field :most_recent_last_sent_email_views_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "mostRecentLastSentEmailViewsTimestamp"

      field :most_recent_last_sent_email_link_clicked_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "mostRecentLastSentEmailLinkClickedTimestamp"

      field :most_recent_sent_emails_views_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "mostRecentSentEmailsViewsTimestamp"

      field :first_call_log_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstCallLogTimestamp"

      field :first_meeting_notes_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "firstMeetingNotesTimestamp"

      field :total_call_log_duration, -> { Integer }, optional: false, nullable: false, api_name: "totalCallLogDuration"

      field :total_meeting_notes_duration, -> { Integer }, optional: false, nullable: false, api_name: "totalMeetingNotesDuration"

      field :last_touchpoint_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastTouchpointTimestamp"

      field :last_touchpoint_type, -> { String }, optional: true, nullable: true, api_name: "lastTouchpointType"

      field :follower_count, -> { Integer }, optional: false, nullable: false, api_name: "followerCount"

      field :comment_count, -> { Integer }, optional: false, nullable: false, api_name: "commentCount"

      field :gmail_thread_count, -> { Integer }, optional: false, nullable: false, api_name: "gmailThreadCount"

      field :file_count, -> { Integer }, optional: false, nullable: false, api_name: "fileCount"

      field :fields, -> { Internal::Types::Hash[String, Streak_crm::Types::BoxFieldValue] }, optional: false, nullable: false

      field :fields_autofill_status, -> { Internal::Types::Hash[String, Streak_crm::Types::BoxAutofillStatus] }, optional: true, nullable: true, api_name: "fieldsAutofillStatus"

      field :stage_history_entries, -> { Internal::Types::Array[Streak_crm::Types::BoxStageHistoryEntry] }, optional: true, nullable: true, api_name: "stageHistoryEntries"

      field :key, -> { String }, optional: false, nullable: false

      field :freshness, -> { Float }, optional: false, nullable: false

      field :violations, -> { Internal::Types::Array[Streak_crm::Types::BoxViolation] }, optional: true, nullable: true
    end
  end
end
