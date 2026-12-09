# frozen_string_literal: true

require "json"
require "net/http"
require "securerandom"
require "time"

require_relative "StreakCRM/version"
require_relative "StreakCRM/internal/json/serializable"
require_relative "StreakCRM/internal/types/type"
require_relative "StreakCRM/internal/types/utils"
require_relative "StreakCRM/internal/types/union"
require_relative "StreakCRM/internal/errors/constraint_error"
require_relative "StreakCRM/internal/errors/type_error"
require_relative "StreakCRM/internal/http/base_request"
require_relative "StreakCRM/internal/json/request"
require_relative "StreakCRM/internal/http/raw_client"
require_relative "StreakCRM/internal/multipart/multipart_encoder"
require_relative "StreakCRM/internal/multipart/multipart_form_data_part"
require_relative "StreakCRM/internal/multipart/multipart_form_data"
require_relative "StreakCRM/internal/multipart/multipart_request"
require_relative "StreakCRM/internal/types/model/field"
require_relative "StreakCRM/internal/types/model"
require_relative "StreakCRM/internal/types/array"
require_relative "StreakCRM/internal/types/boolean"
require_relative "StreakCRM/internal/types/enum"
require_relative "StreakCRM/internal/types/hash"
require_relative "StreakCRM/internal/types/unknown"
require_relative "StreakCRM/errors/api_error"
require_relative "StreakCRM/errors/response_error"
require_relative "StreakCRM/errors/client_error"
require_relative "StreakCRM/errors/redirect_error"
require_relative "StreakCRM/errors/server_error"
require_relative "StreakCRM/errors/timeout_error"
require_relative "StreakCRM/internal/iterators/item_iterator"
require_relative "StreakCRM/internal/iterators/cursor_item_iterator"
require_relative "StreakCRM/internal/iterators/offset_item_iterator"
require_relative "StreakCRM/internal/iterators/cursor_page_iterator"
require_relative "StreakCRM/internal/iterators/offset_page_iterator"
require_relative "StreakCRM/errors/connection_error"
require_relative "StreakCRM/client"
require_relative "StreakCRM/api_keys/client"
require_relative "StreakCRM/api_keys/types/get_api_keys_request"
require_relative "StreakCRM/api_keys/types/create_api_key_request"
require_relative "StreakCRM/api_keys/types/delete_api_key_request"
require_relative "StreakCRM/boxes/client"
require_relative "StreakCRM/boxes/types/get_box_request"
require_relative "StreakCRM/boxes/types/box_update_body"
require_relative "StreakCRM/boxes/types/delete_box_request"
require_relative "StreakCRM/boxes/types/list_box_fields_request"
require_relative "StreakCRM/boxes/types/update_fields_request"
require_relative "StreakCRM/boxes/types/get_box_field_request"
require_relative "StreakCRM/boxes/types/box_field_update_body"
require_relative "StreakCRM/boxes/types/get_box_markdown_request"
require_relative "StreakCRM/boxes/types/get_recent_boxes_request"
require_relative "StreakCRM/boxes/types/get_trending_boxes_request"
require_relative "StreakCRM/boxes/types/get_timeline_request"
require_relative "StreakCRM/boxes/types/list_contact_boxes_request"
require_relative "StreakCRM/boxes/types/list_organization_boxes_request"
require_relative "StreakCRM/boxes/types/list_boxes_request"
require_relative "StreakCRM/boxes/types/box_create_body"
require_relative "StreakCRM/boxes/types/batch_delete_boxes_request"
require_relative "StreakCRM/boxes/types/batch_get_boxes_request"
require_relative "StreakCRM/boxes/types/batch_update_boxes_request"
require_relative "StreakCRM/pipelines/client"
require_relative "StreakCRM/pipelines/types/list_fields_request"
require_relative "StreakCRM/pipelines/types/get_field_request"
require_relative "StreakCRM/pipelines/types/pipeline_field_update"
require_relative "StreakCRM/pipelines/types/delete_field_request"
require_relative "StreakCRM/pipelines/types/list_pipelines_request"
require_relative "StreakCRM/pipelines/types/pipeline_create"
require_relative "StreakCRM/pipelines/types/get_pipeline_request"
require_relative "StreakCRM/pipelines/types/pipeline_update"
require_relative "StreakCRM/pipelines/types/delete_pipeline_request"
require_relative "StreakCRM/pipelines/types/create_field_request"
require_relative "StreakCRM/users/client"
require_relative "StreakCRM/users/types/get_user_request"
require_relative "StreakCRM/users/types/user_update_body"
require_relative "StreakCRM/users/types/get_users_on_team_request"
require_relative "StreakCRM/users/types/user_settings_v2body"
require_relative "StreakCRM/comments/client"
require_relative "StreakCRM/comments/types/get_comments_request"
require_relative "StreakCRM/comments/types/comment_create_body"
require_relative "StreakCRM/comments/types/get_comment_request"
require_relative "StreakCRM/comments/types/comment_update_body"
require_relative "StreakCRM/comments/types/delete_comment_request"
require_relative "StreakCRM/comments/types/react_to_comment_request"
require_relative "StreakCRM/comments/types/unreact_to_comment_request"
require_relative "StreakCRM/meetings/client"
require_relative "StreakCRM/meetings/types/get_meetings_request"
require_relative "StreakCRM/meetings/types/meeting_create_body"
require_relative "StreakCRM/meetings/types/get_meeting_request"
require_relative "StreakCRM/meetings/types/meeting_update_body"
require_relative "StreakCRM/meetings/types/delete_meeting_request"
require_relative "StreakCRM/tasks/client"
require_relative "StreakCRM/tasks/types/get_tasks_for_box_request"
require_relative "StreakCRM/tasks/types/task_create_body"
require_relative "StreakCRM/tasks/types/get_assigned_tasks_request"
require_relative "StreakCRM/tasks/types/get_task_request"
require_relative "StreakCRM/tasks/types/task_update_body"
require_relative "StreakCRM/tasks/types/delete_task_request"
require_relative "StreakCRM/contacts/client"
require_relative "StreakCRM/contacts/types/get_contact_request"
require_relative "StreakCRM/contacts/types/contact_update"
require_relative "StreakCRM/contacts/types/delete_contact_request"
require_relative "StreakCRM/contacts/types/list_contacts_request"
require_relative "StreakCRM/contacts/types/contact_create"
require_relative "StreakCRM/contacts/types/list_contact_fields_request"
require_relative "StreakCRM/contacts/types/create_contact_field_request"
require_relative "StreakCRM/contacts/types/get_contact_field_request"
require_relative "StreakCRM/contacts/types/update_contact_field_request"
require_relative "StreakCRM/contacts/types/delete_contact_field_request"
require_relative "StreakCRM/contacts/types/update_contact_field_value_request"
require_relative "StreakCRM/organizations/client"
require_relative "StreakCRM/organizations/types/get_organization_request"
require_relative "StreakCRM/organizations/types/organization_update_body"
require_relative "StreakCRM/organizations/types/delete_organization_request"
require_relative "StreakCRM/organizations/types/list_organizations_request"
require_relative "StreakCRM/organizations/types/organization_create_body"
require_relative "StreakCRM/organizations/types/list_organization_fields_request"
require_relative "StreakCRM/organizations/types/create_organization_field_request"
require_relative "StreakCRM/organizations/types/get_organization_field_request"
require_relative "StreakCRM/organizations/types/update_organization_field_request"
require_relative "StreakCRM/organizations/types/delete_organization_field_request"
require_relative "StreakCRM/organizations/types/update_organization_field_value_request"
require_relative "StreakCRM/snippets/client"
require_relative "StreakCRM/snippets/types/list_pipeline_snippets_request"
require_relative "StreakCRM/snippets/types/list_snippets_request"
require_relative "StreakCRM/snippets/types/snippet_create_body"
require_relative "StreakCRM/snippets/types/get_snippet_request"
require_relative "StreakCRM/snippets/types/snippet_update_body"
require_relative "StreakCRM/snippets/types/delete_snippet_request"
require_relative "StreakCRM/pipeline_stages/client"
require_relative "StreakCRM/pipeline_stages/types/list_stages_request"
require_relative "StreakCRM/pipeline_stages/types/pipeline_stage_create"
require_relative "StreakCRM/pipeline_stages/types/get_stage_request"
require_relative "StreakCRM/pipeline_stages/types/pipeline_stage_update"
require_relative "StreakCRM/pipeline_stages/types/delete_stage_request"
require_relative "StreakCRM/webhooks/client"
require_relative "StreakCRM/webhooks/types/get_web_hooks_for_pipeline_request"
require_relative "StreakCRM/webhooks/types/create_web_hook_for_pipeline_request"
require_relative "StreakCRM/webhooks/types/get_web_hooks_for_team_request"
require_relative "StreakCRM/webhooks/types/create_web_hook_for_team_request"
require_relative "StreakCRM/webhooks/types/get_web_hook_request"
require_relative "StreakCRM/webhooks/types/web_hook_update_body"
require_relative "StreakCRM/webhooks/types/delete_web_hook_request"
require_relative "StreakCRM/teams/client"
require_relative "StreakCRM/teams/types/team_create_body"
require_relative "StreakCRM/teams/types/get_team_request"
require_relative "StreakCRM/teams/types/team_update_body"
require_relative "StreakCRM/teams/types/get_current_user_teams_request"
require_relative "StreakCRM/types/search_request"
require_relative "StreakCRM/environment"

module StreakCRM
  module Types
    autoload :BoxFormulaInput, ::File.join(__dir__, "StreakCRM/types/box_formula_input")
    autoload :ActionType, ::File.join(__dir__, "StreakCRM/types/action_type")
    autoload :APIKeyType, ::File.join(__dir__, "StreakCRM/types/api_key_type")
    autoload :APIKey, ::File.join(__dir__, "StreakCRM/types/api_key")
    autoload :AutoboxingSource, ::File.join(__dir__, "StreakCRM/types/autoboxing_source")
    autoload :AutoboxType, ::File.join(__dir__, "StreakCRM/types/autobox_type")
    autoload :Action, ::File.join(__dir__, "StreakCRM/types/action")
    autoload :ActivitySourceType, ::File.join(__dir__, "StreakCRM/types/activity_source_type")
    autoload :AgentRunOutput, ::File.join(__dir__, "StreakCRM/types/agent_run_output")
    autoload :AgentRunBrief, ::File.join(__dir__, "StreakCRM/types/agent_run_brief")
    autoload :CalendarEventAttachment, ::File.join(__dir__, "StreakCRM/types/calendar_event_attachment")
    autoload :CalendarEventAttendee, ::File.join(__dir__, "StreakCRM/types/calendar_event_attendee")
    autoload :CalendarEventConferenceEntryPoint, ::File.join(__dir__, "StreakCRM/types/calendar_event_conference_entry_point")
    autoload :CalendarEventConferenceSolutionKey, ::File.join(__dir__, "StreakCRM/types/calendar_event_conference_solution_key")
    autoload :CalendarEventConferenceSolution, ::File.join(__dir__, "StreakCRM/types/calendar_event_conference_solution")
    autoload :CalendarEventConferenceData, ::File.join(__dir__, "StreakCRM/types/calendar_event_conference_data")
    autoload :CalendarEventTime, ::File.join(__dir__, "StreakCRM/types/calendar_event_time")
    autoload :GoogleCalendarEvent, ::File.join(__dir__, "StreakCRM/types/google_calendar_event")
    autoload :CalendarEventTimeline, ::File.join(__dir__, "StreakCRM/types/calendar_event_timeline")
    autoload :CommentMention, ::File.join(__dir__, "StreakCRM/types/comment_mention")
    autoload :CommentReaction, ::File.join(__dir__, "StreakCRM/types/comment_reaction")
    autoload :UserBrief, ::File.join(__dir__, "StreakCRM/types/user_brief")
    autoload :CommentReactionSummary, ::File.join(__dir__, "StreakCRM/types/comment_reaction_summary")
    autoload :Comment, ::File.join(__dir__, "StreakCRM/types/comment")
    autoload :File, ::File.join(__dir__, "StreakCRM/types/file")
    autoload :HangoutsChatConversation, ::File.join(__dir__, "StreakCRM/types/hangouts_chat_conversation")
    autoload :MeetingType, ::File.join(__dir__, "StreakCRM/types/meeting_type")
    autoload :Meeting, ::File.join(__dir__, "StreakCRM/types/meeting")
    autoload :NewsfeedEntry, ::File.join(__dir__, "StreakCRM/types/newsfeed_entry")
    autoload :SharedCalendarEvent, ::File.join(__dir__, "StreakCRM/types/shared_calendar_event")
    autoload :Status, ::File.join(__dir__, "StreakCRM/types/status")
    autoload :ThreadParticipant, ::File.join(__dir__, "StreakCRM/types/thread_participant")
    autoload :SharedDraft, ::File.join(__dir__, "StreakCRM/types/shared_draft")
    autoload :ThreadAutobox, ::File.join(__dir__, "StreakCRM/types/thread_autobox")
    autoload :ThreadMessageSource, ::File.join(__dir__, "StreakCRM/types/thread_message_source")
    autoload :ThreadSenderTimestamp, ::File.join(__dir__, "StreakCRM/types/thread_sender_timestamp")
    autoload :UnifiedThreadSummary, ::File.join(__dir__, "StreakCRM/types/unified_thread_summary")
    autoload :ThreadTimelineEntry, ::File.join(__dir__, "StreakCRM/types/thread_timeline_entry")
    autoload :SharedDraftTimelineEntry, ::File.join(__dir__, "StreakCRM/types/shared_draft_timeline_entry")
    autoload :SharedCalendarEventTimelineEntry, ::File.join(__dir__, "StreakCRM/types/shared_calendar_event_timeline_entry")
    autoload :NewsfeedTimelineEntry, ::File.join(__dir__, "StreakCRM/types/newsfeed_timeline_entry")
    autoload :MeetingTimelineEntry, ::File.join(__dir__, "StreakCRM/types/meeting_timeline_entry")
    autoload :HangoutsChatTimelineEntry, ::File.join(__dir__, "StreakCRM/types/hangouts_chat_timeline_entry")
    autoload :FileTimelineEntry, ::File.join(__dir__, "StreakCRM/types/file_timeline_entry")
    autoload :CommentTimelineEntry, ::File.join(__dir__, "StreakCRM/types/comment_timeline_entry")
    autoload :CalendarEventTimelineEntry, ::File.join(__dir__, "StreakCRM/types/calendar_event_timeline_entry")
    autoload :BoxTimelineEntry, ::File.join(__dir__, "StreakCRM/types/box_timeline_entry")
    autoload :AgentRunTimelineEntry, ::File.join(__dir__, "StreakCRM/types/agent_run_timeline_entry")
    autoload :AssigneeInput, ::File.join(__dir__, "StreakCRM/types/assignee_input")
    autoload :AutofillSource, ::File.join(__dir__, "StreakCRM/types/autofill_source")
    autoload :AutofillStatusType, ::File.join(__dir__, "StreakCRM/types/autofill_status_type")
    autoload :BoxContactsItem, ::File.join(__dir__, "StreakCRM/types/box_contacts_item")
    autoload :BoxOrganizationsItem, ::File.join(__dir__, "StreakCRM/types/box_organizations_item")
    autoload :BoxAutofillStatus, ::File.join(__dir__, "StreakCRM/types/box_autofill_status")
    autoload :CalculationStatus, ::File.join(__dir__, "StreakCRM/types/calculation_status")
    autoload :BoxFormulaField, ::File.join(__dir__, "StreakCRM/types/box_formula_field")
    autoload :BoxFieldValue, ::File.join(__dir__, "StreakCRM/types/box_field_value")
    autoload :BoxStageHistoryEntry, ::File.join(__dir__, "StreakCRM/types/box_stage_history_entry")
    autoload :InvalidationType, ::File.join(__dir__, "StreakCRM/types/invalidation_type")
    autoload :ValidationErrorType, ::File.join(__dir__, "StreakCRM/types/validation_error_type")
    autoload :BoxViolation, ::File.join(__dir__, "StreakCRM/types/box_violation")
    autoload :Box, ::File.join(__dir__, "StreakCRM/types/box")
    autoload :BoxContactLinkBody, ::File.join(__dir__, "StreakCRM/types/box_contact_link_body")
    autoload :BoxFieldInput, ::File.join(__dir__, "StreakCRM/types/box_field_input")
    autoload :BoxOrganizationLinkBody, ::File.join(__dir__, "StreakCRM/types/box_organization_link_body")
    autoload :BoxBatchUpdateBody, ::File.join(__dir__, "StreakCRM/types/box_batch_update_body")
    autoload :BoxField, ::File.join(__dir__, "StreakCRM/types/box_field")
    autoload :BoxFieldBatchUpdateBodyValue, ::File.join(__dir__, "StreakCRM/types/box_field_batch_update_body_value")
    autoload :BoxFieldBatchUpdateBody, ::File.join(__dir__, "StreakCRM/types/box_field_batch_update_body")
    autoload :BoxTimeline, ::File.join(__dir__, "StreakCRM/types/box_timeline")
    autoload :CaseSortByOption, ::File.join(__dir__, "StreakCRM/types/case_sort_by_option")
    autoload :ColoredIconName, ::File.join(__dir__, "StreakCRM/types/colored_icon_name")
    autoload :ColoredIcon, ::File.join(__dir__, "StreakCRM/types/colored_icon")
    autoload :ColoredIconBodyIcon, ::File.join(__dir__, "StreakCRM/types/colored_icon_body_icon")
    autoload :ColoredIconBody, ::File.join(__dir__, "StreakCRM/types/colored_icon_body")
    autoload :CommentMentionBody, ::File.join(__dir__, "StreakCRM/types/comment_mention_body")
    autoload :CommentReactionBody, ::File.join(__dir__, "StreakCRM/types/comment_reaction_body")
    autoload :ContactLink, ::File.join(__dir__, "StreakCRM/types/contact_link")
    autoload :OrganizationLink, ::File.join(__dir__, "StreakCRM/types/organization_link")
    autoload :Contact, ::File.join(__dir__, "StreakCRM/types/contact")
    autoload :ContactKeyBatch, ::File.join(__dir__, "StreakCRM/types/contact_key_batch")
    autoload :ContactLinkInput, ::File.join(__dir__, "StreakCRM/types/contact_link_input")
    autoload :ContactPage, ::File.join(__dir__, "StreakCRM/types/contact_page")
    autoload :FieldType, ::File.join(__dir__, "StreakCRM/types/field_type")
    autoload :TeamDropdownItem, ::File.join(__dir__, "StreakCRM/types/team_dropdown_item")
    autoload :TeamDropdownSettingsUpdate, ::File.join(__dir__, "StreakCRM/types/team_dropdown_settings_update")
    autoload :TeamTagItem, ::File.join(__dir__, "StreakCRM/types/team_tag_item")
    autoload :TeamTagSettingsUpdate, ::File.join(__dir__, "StreakCRM/types/team_tag_settings_update")
    autoload :DirectoryFieldBody, ::File.join(__dir__, "StreakCRM/types/directory_field_body")
    autoload :DirectoryFieldValueUpdateBody, ::File.join(__dir__, "StreakCRM/types/directory_field_value_update_body")
    autoload :EmailSharing, ::File.join(__dir__, "StreakCRM/types/email_sharing")
    autoload :FileType, ::File.join(__dir__, "StreakCRM/types/file_type")
    autoload :InviteStatus, ::File.join(__dir__, "StreakCRM/types/invite_status")
    autoload :ListIndicator, ::File.join(__dir__, "StreakCRM/types/list_indicator")
    autoload :NotificationChannel, ::File.join(__dir__, "StreakCRM/types/notification_channel")
    autoload :OperationResponse, ::File.join(__dir__, "StreakCRM/types/operation_response")
    autoload :Organization, ::File.join(__dir__, "StreakCRM/types/organization")
    autoload :OrganizationLinkInput, ::File.join(__dir__, "StreakCRM/types/organization_link_input")
    autoload :OrganizationPage, ::File.join(__dir__, "StreakCRM/types/organization_page")
    autoload :ParticipantRole, ::File.join(__dir__, "StreakCRM/types/participant_role")
    autoload :PipelineAutofillSource, ::File.join(__dir__, "StreakCRM/types/pipeline_autofill_source")
    autoload :PipelineAiSettings, ::File.join(__dir__, "StreakCRM/types/pipeline_ai_settings")
    autoload :PipelineConditionalCheck, ::File.join(__dir__, "StreakCRM/types/pipeline_conditional_check")
    autoload :PipelineDropdownItem, ::File.join(__dir__, "StreakCRM/types/pipeline_dropdown_item")
    autoload :PipelineDropdownSettings, ::File.join(__dir__, "StreakCRM/types/pipeline_dropdown_settings")
    autoload :PipelineTagItem, ::File.join(__dir__, "StreakCRM/types/pipeline_tag_item")
    autoload :PipelineTagSettings, ::File.join(__dir__, "StreakCRM/types/pipeline_tag_settings")
    autoload :PipelineField, ::File.join(__dir__, "StreakCRM/types/pipeline_field")
    autoload :PipelinePermission, ::File.join(__dir__, "StreakCRM/types/pipeline_permission")
    autoload :PipelinePermissionSet, ::File.join(__dir__, "StreakCRM/types/pipeline_permission_set")
    autoload :PipelineSharingEntry, ::File.join(__dir__, "StreakCRM/types/pipeline_sharing_entry")
    autoload :PipelineStageColor, ::File.join(__dir__, "StreakCRM/types/pipeline_stage_color")
    autoload :PipelineStage, ::File.join(__dir__, "StreakCRM/types/pipeline_stage")
    autoload :WorkflowTheme, ::File.join(__dir__, "StreakCRM/types/workflow_theme")
    autoload :Pipeline, ::File.join(__dir__, "StreakCRM/types/pipeline")
    autoload :PipelineFieldAiSettingsUpdate, ::File.join(__dir__, "StreakCRM/types/pipeline_field_ai_settings_update")
    autoload :PipelineFieldCreate, ::File.join(__dir__, "StreakCRM/types/pipeline_field_create")
    autoload :PipelineFieldDropdownItemUpdate, ::File.join(__dir__, "StreakCRM/types/pipeline_field_dropdown_item_update")
    autoload :PipelineFieldDropdownSettingsUpdate, ::File.join(__dir__, "StreakCRM/types/pipeline_field_dropdown_settings_update")
    autoload :PipelineFieldTagItemUpdate, ::File.join(__dir__, "StreakCRM/types/pipeline_field_tag_item_update")
    autoload :PipelineFieldTagSettingsUpdate, ::File.join(__dir__, "StreakCRM/types/pipeline_field_tag_settings_update")
    autoload :PipelinePermissionInput, ::File.join(__dir__, "StreakCRM/types/pipeline_permission_input")
    autoload :PipelinePermissionSetInput, ::File.join(__dir__, "StreakCRM/types/pipeline_permission_set_input")
    autoload :PipelineSharingEntryInput, ::File.join(__dir__, "StreakCRM/types/pipeline_sharing_entry_input")
    autoload :ReminderStatus, ::File.join(__dir__, "StreakCRM/types/reminder_status")
    autoload :Role, ::File.join(__dir__, "StreakCRM/types/role")
    autoload :SnippetType, ::File.join(__dir__, "StreakCRM/types/snippet_type")
    autoload :SearchBoxResult, ::File.join(__dir__, "StreakCRM/types/search_box_result")
    autoload :SearchContactResult, ::File.join(__dir__, "StreakCRM/types/search_contact_result")
    autoload :SearchOrganizationResult, ::File.join(__dir__, "StreakCRM/types/search_organization_result")
    autoload :SearchResults, ::File.join(__dir__, "StreakCRM/types/search_results")
    autoload :SearchResponse, ::File.join(__dir__, "StreakCRM/types/search_response")
    autoload :Snippet, ::File.join(__dir__, "StreakCRM/types/snippet")
    autoload :TaskStatus, ::File.join(__dir__, "StreakCRM/types/task_status")
    autoload :TaskAction, ::File.join(__dir__, "StreakCRM/types/task_action")
    autoload :Task, ::File.join(__dir__, "StreakCRM/types/task")
    autoload :TeamACLEntry, ::File.join(__dir__, "StreakCRM/types/team_acl_entry")
    autoload :TeamBasedPermissions, ::File.join(__dir__, "StreakCRM/types/team_based_permissions")
    autoload :TeamDropdownSettings, ::File.join(__dir__, "StreakCRM/types/team_dropdown_settings")
    autoload :TeamTagSettings, ::File.join(__dir__, "StreakCRM/types/team_tag_settings")
    autoload :TeamField, ::File.join(__dir__, "StreakCRM/types/team_field")
    autoload :TeamFieldSettings, ::File.join(__dir__, "StreakCRM/types/team_field_settings")
    autoload :TeamMember, ::File.join(__dir__, "StreakCRM/types/team_member")
    autoload :Team, ::File.join(__dir__, "StreakCRM/types/team")
    autoload :TeamACLEntryUpdate, ::File.join(__dir__, "StreakCRM/types/team_acl_entry_update")
    autoload :TeamBasedPermissionsUpdate, ::File.join(__dir__, "StreakCRM/types/team_based_permissions_update")
    autoload :TeamFieldDefinitions, ::File.join(__dir__, "StreakCRM/types/team_field_definitions")
    autoload :TeamFieldUpdate, ::File.join(__dir__, "StreakCRM/types/team_field_update")
    autoload :TeamFieldSettingsUpdate, ::File.join(__dir__, "StreakCRM/types/team_field_settings_update")
    autoload :TeamMemberCreate, ::File.join(__dir__, "StreakCRM/types/team_member_create")
    autoload :TeamMemberUpdate, ::File.join(__dir__, "StreakCRM/types/team_member_update")
    autoload :TouchPointType, ::File.join(__dir__, "StreakCRM/types/touch_point_type")
    autoload :TrendingBox, ::File.join(__dir__, "StreakCRM/types/trending_box")
    autoload :UserType, ::File.join(__dir__, "StreakCRM/types/user_type")
    autoload :User, ::File.join(__dir__, "StreakCRM/types/user")
    autoload :UserSettings, ::File.join(__dir__, "StreakCRM/types/user_settings")
    autoload :Visibility, ::File.join(__dir__, "StreakCRM/types/visibility")
    autoload :WebHookEvent, ::File.join(__dir__, "StreakCRM/types/web_hook_event")
    autoload :WebHook, ::File.join(__dir__, "StreakCRM/types/web_hook")
    autoload :WebHookCreateBody, ::File.join(__dir__, "StreakCRM/types/web_hook_create_body")
    autoload :ComRewardlyMailfooBoxTimelineToken, ::File.join(__dir__, "StreakCRM/types/com_rewardly_mailfoo_box_timeline_token")
    autoload :BoxListResponse, ::File.join(__dir__, "StreakCRM/types/box_list_response")
    autoload :TrendingBoxListResponse, ::File.join(__dir__, "StreakCRM/types/trending_box_list_response")
    autoload :WebHookListResponse, ::File.join(__dir__, "StreakCRM/types/web_hook_list_response")
    autoload :BoxListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/box_list_response_with_paging")
    autoload :CommentListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/comment_list_response_with_paging")
    autoload :MeetingListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/meeting_list_response_with_paging")
    autoload :PipelineListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/pipeline_list_response_with_paging")
    autoload :SnippetListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/snippet_list_response_with_paging")
    autoload :TaskListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/task_list_response_with_paging")
    autoload :TeamListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/team_list_response_with_paging")
    autoload :UserListResponseWithPaging, ::File.join(__dir__, "StreakCRM/types/user_list_response_with_paging")
  end

  module Boxes
    module Types
      autoload :BoxFieldUpdateBodyValue, ::File.join(__dir__, "StreakCRM/boxes/types/box_field_update_body_value")
      autoload :GetTimelineRequestDirection, ::File.join(__dir__, "StreakCRM/boxes/types/get_timeline_request_direction")
      autoload :ListBoxesRequestSortBy, ::File.join(__dir__, "StreakCRM/boxes/types/list_boxes_request_sort_by")
    end
  end
end
