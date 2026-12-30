# frozen_string_literal: true

require "json"
require "net/http"
require "securerandom"
require "time"

require_relative "streak_crm/version"
require_relative "streak_crm/internal/json/serializable"
require_relative "streak_crm/internal/types/type"
require_relative "streak_crm/internal/types/utils"
require_relative "streak_crm/internal/types/union"
require_relative "streak_crm/internal/errors/constraint_error"
require_relative "streak_crm/internal/errors/type_error"
require_relative "streak_crm/internal/http/base_request"
require_relative "streak_crm/internal/json/request"
require_relative "streak_crm/internal/http/raw_client"
require_relative "streak_crm/internal/multipart/multipart_encoder"
require_relative "streak_crm/internal/multipart/multipart_form_data_part"
require_relative "streak_crm/internal/multipart/multipart_form_data"
require_relative "streak_crm/internal/multipart/multipart_request"
require_relative "streak_crm/internal/types/model/field"
require_relative "streak_crm/internal/types/model"
require_relative "streak_crm/internal/types/array"
require_relative "streak_crm/internal/types/boolean"
require_relative "streak_crm/internal/types/enum"
require_relative "streak_crm/internal/types/hash"
require_relative "streak_crm/internal/types/unknown"
require_relative "streak_crm/errors/api_error"
require_relative "streak_crm/errors/response_error"
require_relative "streak_crm/errors/client_error"
require_relative "streak_crm/errors/redirect_error"
require_relative "streak_crm/errors/server_error"
require_relative "streak_crm/errors/timeout_error"
require_relative "streak_crm/internal/iterators/item_iterator"
require_relative "streak_crm/internal/iterators/cursor_item_iterator"
require_relative "streak_crm/internal/iterators/offset_item_iterator"
require_relative "streak_crm/internal/iterators/cursor_page_iterator"
require_relative "streak_crm/internal/iterators/offset_page_iterator"
require_relative "streak_crm/errors/connection_error"
require_relative "streak_crm/client"
require_relative "streak_crm/api_keys/client"
require_relative "streak_crm/api_keys/types/get_api_keys_request"
require_relative "streak_crm/api_keys/types/create_api_key_request"
require_relative "streak_crm/api_keys/types/delete_api_key_request"
require_relative "streak_crm/boxes/client"
require_relative "streak_crm/boxes/types/get_box_request"
require_relative "streak_crm/boxes/types/box_update_body"
require_relative "streak_crm/boxes/types/delete_box_request"
require_relative "streak_crm/boxes/types/list_box_fields_request"
require_relative "streak_crm/boxes/types/update_fields_request"
require_relative "streak_crm/boxes/types/get_box_field_request"
require_relative "streak_crm/boxes/types/box_field_update_body"
require_relative "streak_crm/boxes/types/get_box_markdown_request"
require_relative "streak_crm/boxes/types/get_recent_boxes_request"
require_relative "streak_crm/boxes/types/get_trending_boxes_request"
require_relative "streak_crm/boxes/types/get_timeline_request"
require_relative "streak_crm/boxes/types/list_contact_boxes_request"
require_relative "streak_crm/boxes/types/list_organization_boxes_request"
require_relative "streak_crm/boxes/types/list_boxes_request"
require_relative "streak_crm/boxes/types/box_create_body"
require_relative "streak_crm/boxes/types/batch_delete_boxes_request"
require_relative "streak_crm/boxes/types/batch_get_boxes_request"
require_relative "streak_crm/boxes/types/batch_update_boxes_request"
require_relative "streak_crm/users/client"
require_relative "streak_crm/users/types/get_user_request"
require_relative "streak_crm/users/types/user_update_body"
require_relative "streak_crm/users/types/get_users_on_team_request"
require_relative "streak_crm/users/types/agent_user_create_body"
require_relative "streak_crm/users/types/user_settings_v2body"
require_relative "streak_crm/agents/client"
require_relative "streak_crm/agents/types/get_agent_sessions_request"
require_relative "streak_crm/agents/types/get_session_request"
require_relative "streak_crm/agents/types/get_team_agent_stats_request"
require_relative "streak_crm/comments/client"
require_relative "streak_crm/comments/types/get_comments_request"
require_relative "streak_crm/comments/types/comment_create_body"
require_relative "streak_crm/comments/types/get_comment_request"
require_relative "streak_crm/comments/types/comment_update_body"
require_relative "streak_crm/comments/types/delete_comment_request"
require_relative "streak_crm/comments/types/react_to_comment_request"
require_relative "streak_crm/comments/types/unreact_to_comment_request"
require_relative "streak_crm/meetings/client"
require_relative "streak_crm/meetings/types/get_meetings_request"
require_relative "streak_crm/meetings/types/meeting_create_body"
require_relative "streak_crm/meetings/types/get_meeting_request"
require_relative "streak_crm/meetings/types/meeting_update_body"
require_relative "streak_crm/meetings/types/delete_meeting_request"
require_relative "streak_crm/tasks/client"
require_relative "streak_crm/tasks/types/get_tasks_for_box_request"
require_relative "streak_crm/tasks/types/task_create_body"
require_relative "streak_crm/tasks/types/get_assigned_tasks_request"
require_relative "streak_crm/tasks/types/get_task_request"
require_relative "streak_crm/tasks/types/task_update_body"
require_relative "streak_crm/tasks/types/delete_task_request"
require_relative "streak_crm/contacts/client"
require_relative "streak_crm/contacts/types/get_contact_request"
require_relative "streak_crm/contacts/types/contact_update"
require_relative "streak_crm/contacts/types/delete_contact_request"
require_relative "streak_crm/contacts/types/list_contacts_request"
require_relative "streak_crm/contacts/types/contact_create"
require_relative "streak_crm/contacts/types/list_contact_fields_request"
require_relative "streak_crm/contacts/types/create_contact_field_request"
require_relative "streak_crm/contacts/types/get_contact_field_request"
require_relative "streak_crm/contacts/types/update_contact_field_request"
require_relative "streak_crm/contacts/types/delete_contact_field_request"
require_relative "streak_crm/contacts/types/update_contact_field_value_request"
require_relative "streak_crm/organizations/client"
require_relative "streak_crm/organizations/types/get_organization_request"
require_relative "streak_crm/organizations/types/organization_update_body"
require_relative "streak_crm/organizations/types/delete_organization_request"
require_relative "streak_crm/organizations/types/list_organizations_request"
require_relative "streak_crm/organizations/types/organization_create_body"
require_relative "streak_crm/organizations/types/list_organization_fields_request"
require_relative "streak_crm/organizations/types/create_organization_field_request"
require_relative "streak_crm/organizations/types/get_organization_field_request"
require_relative "streak_crm/organizations/types/update_organization_field_request"
require_relative "streak_crm/organizations/types/delete_organization_field_request"
require_relative "streak_crm/organizations/types/update_organization_field_value_request"
require_relative "streak_crm/pipelines/client"
require_relative "streak_crm/pipelines/types/list_pipelines_request"
require_relative "streak_crm/pipelines/types/pipeline_create"
require_relative "streak_crm/pipelines/types/get_pipeline_request"
require_relative "streak_crm/pipelines/types/pipeline_update"
require_relative "streak_crm/pipelines/types/delete_pipeline_request"
require_relative "streak_crm/snippets/client"
require_relative "streak_crm/snippets/types/list_pipeline_snippets_request"
require_relative "streak_crm/snippets/types/list_snippets_request"
require_relative "streak_crm/snippets/types/snippet_create_body"
require_relative "streak_crm/snippets/types/get_snippet_request"
require_relative "streak_crm/snippets/types/snippet_update_body"
require_relative "streak_crm/snippets/types/delete_snippet_request"
require_relative "streak_crm/webhooks/client"
require_relative "streak_crm/webhooks/types/get_web_hooks_for_pipeline_request"
require_relative "streak_crm/webhooks/types/create_web_hook_for_pipeline_request"
require_relative "streak_crm/webhooks/types/get_web_hooks_for_team_request"
require_relative "streak_crm/webhooks/types/create_web_hook_for_team_request"
require_relative "streak_crm/webhooks/types/get_web_hook_request"
require_relative "streak_crm/webhooks/types/web_hook_update_body"
require_relative "streak_crm/webhooks/types/delete_web_hook_request"
require_relative "streak_crm/teams/client"
require_relative "streak_crm/teams/types/team_create_body"
require_relative "streak_crm/teams/types/get_team_request"
require_relative "streak_crm/teams/types/team_update_body"
require_relative "streak_crm/teams/types/get_current_user_teams_request"
require_relative "streak_crm/pipelines/fields/client"
require_relative "streak_crm/pipelines/fields/types/list_fields_request"
require_relative "streak_crm/pipelines/fields/types/get_fields_request"
require_relative "streak_crm/pipelines/fields/types/pipeline_field_update"
require_relative "streak_crm/pipelines/fields/types/delete_fields_request"
require_relative "streak_crm/pipelines/fields/types/create_fields_request"
require_relative "streak_crm/pipelines/stages/client"
require_relative "streak_crm/pipelines/stages/types/list_stages_request"
require_relative "streak_crm/pipelines/stages/types/pipeline_stage_create"
require_relative "streak_crm/pipelines/stages/types/get_stages_request"
require_relative "streak_crm/pipelines/stages/types/pipeline_stage_update"
require_relative "streak_crm/pipelines/stages/types/delete_stages_request"
require_relative "streak_crm/types/search_request"
require_relative "streak_crm/environment"

module Streak_crm
  module Types
    autoload :BoxFormulaInput, ::File.join(__dir__, "streak_crm/types/box_formula_input")
    autoload :ActionType, ::File.join(__dir__, "streak_crm/types/action_type")
    autoload :APIKeyType, ::File.join(__dir__, "streak_crm/types/api_key_type")
    autoload :APIKey, ::File.join(__dir__, "streak_crm/types/api_key")
    autoload :AutoboxingSource, ::File.join(__dir__, "streak_crm/types/autoboxing_source")
    autoload :AutoboxType, ::File.join(__dir__, "streak_crm/types/autobox_type")
    autoload :Action, ::File.join(__dir__, "streak_crm/types/action")
    autoload :ActivitySourceType, ::File.join(__dir__, "streak_crm/types/activity_source_type")
    autoload :AgentAssignmentMode, ::File.join(__dir__, "streak_crm/types/agent_assignment_mode")
    autoload :AgentDailySessionCount, ::File.join(__dir__, "streak_crm/types/agent_daily_session_count")
    autoload :AgentInvocation, ::File.join(__dir__, "streak_crm/types/agent_invocation")
    autoload :AgentInvocationDetail, ::File.join(__dir__, "streak_crm/types/agent_invocation_detail")
    autoload :AgentSession, ::File.join(__dir__, "streak_crm/types/agent_session")
    autoload :CalendarEventAttachment, ::File.join(__dir__, "streak_crm/types/calendar_event_attachment")
    autoload :CalendarEventAttendee, ::File.join(__dir__, "streak_crm/types/calendar_event_attendee")
    autoload :CalendarEventConferenceEntryPoint, ::File.join(__dir__, "streak_crm/types/calendar_event_conference_entry_point")
    autoload :CalendarEventConferenceSolutionKey, ::File.join(__dir__, "streak_crm/types/calendar_event_conference_solution_key")
    autoload :CalendarEventConferenceSolution, ::File.join(__dir__, "streak_crm/types/calendar_event_conference_solution")
    autoload :CalendarEventConferenceData, ::File.join(__dir__, "streak_crm/types/calendar_event_conference_data")
    autoload :CalendarEventTime, ::File.join(__dir__, "streak_crm/types/calendar_event_time")
    autoload :GoogleCalendarEvent, ::File.join(__dir__, "streak_crm/types/google_calendar_event")
    autoload :CalendarEventTimeline, ::File.join(__dir__, "streak_crm/types/calendar_event_timeline")
    autoload :CommentMention, ::File.join(__dir__, "streak_crm/types/comment_mention")
    autoload :CommentReaction, ::File.join(__dir__, "streak_crm/types/comment_reaction")
    autoload :UserBrief, ::File.join(__dir__, "streak_crm/types/user_brief")
    autoload :CommentReactionSummary, ::File.join(__dir__, "streak_crm/types/comment_reaction_summary")
    autoload :Comment, ::File.join(__dir__, "streak_crm/types/comment")
    autoload :File, ::File.join(__dir__, "streak_crm/types/file")
    autoload :HangoutsChatConversation, ::File.join(__dir__, "streak_crm/types/hangouts_chat_conversation")
    autoload :MeetingType, ::File.join(__dir__, "streak_crm/types/meeting_type")
    autoload :Meeting, ::File.join(__dir__, "streak_crm/types/meeting")
    autoload :NewsfeedEntry, ::File.join(__dir__, "streak_crm/types/newsfeed_entry")
    autoload :SharedCalendarEvent, ::File.join(__dir__, "streak_crm/types/shared_calendar_event")
    autoload :Status, ::File.join(__dir__, "streak_crm/types/status")
    autoload :ThreadParticipant, ::File.join(__dir__, "streak_crm/types/thread_participant")
    autoload :SharedDraft, ::File.join(__dir__, "streak_crm/types/shared_draft")
    autoload :ThreadAutobox, ::File.join(__dir__, "streak_crm/types/thread_autobox")
    autoload :ThreadMessageSource, ::File.join(__dir__, "streak_crm/types/thread_message_source")
    autoload :ThreadSenderTimestamp, ::File.join(__dir__, "streak_crm/types/thread_sender_timestamp")
    autoload :UnifiedThreadSummary, ::File.join(__dir__, "streak_crm/types/unified_thread_summary")
    autoload :ThreadTimelineEntry, ::File.join(__dir__, "streak_crm/types/thread_timeline_entry")
    autoload :SharedDraftTimelineEntry, ::File.join(__dir__, "streak_crm/types/shared_draft_timeline_entry")
    autoload :SharedCalendarEventTimelineEntry, ::File.join(__dir__, "streak_crm/types/shared_calendar_event_timeline_entry")
    autoload :NewsfeedTimelineEntry, ::File.join(__dir__, "streak_crm/types/newsfeed_timeline_entry")
    autoload :MeetingTimelineEntry, ::File.join(__dir__, "streak_crm/types/meeting_timeline_entry")
    autoload :HangoutsChatTimelineEntry, ::File.join(__dir__, "streak_crm/types/hangouts_chat_timeline_entry")
    autoload :FileTimelineEntry, ::File.join(__dir__, "streak_crm/types/file_timeline_entry")
    autoload :CommentTimelineEntry, ::File.join(__dir__, "streak_crm/types/comment_timeline_entry")
    autoload :CalendarEventTimelineEntry, ::File.join(__dir__, "streak_crm/types/calendar_event_timeline_entry")
    autoload :BoxTimelineEntry, ::File.join(__dir__, "streak_crm/types/box_timeline_entry")
    autoload :AgentRunTimelineEntry, ::File.join(__dir__, "streak_crm/types/agent_run_timeline_entry")
    autoload :AgentSessionTranscriptMessage, ::File.join(__dir__, "streak_crm/types/agent_session_transcript_message")
    autoload :AgentSessionTranscriptReasoning, ::File.join(__dir__, "streak_crm/types/agent_session_transcript_reasoning")
    autoload :ToolCallStatus, ::File.join(__dir__, "streak_crm/types/tool_call_status")
    autoload :AgentSessionTranscriptToolCall, ::File.join(__dir__, "streak_crm/types/agent_session_transcript_tool_call")
    autoload :AgentSessionTranscriptEntry, ::File.join(__dir__, "streak_crm/types/agent_session_transcript_entry")
    autoload :AgentSessionDetail, ::File.join(__dir__, "streak_crm/types/agent_session_detail")
    autoload :AgentSessionList, ::File.join(__dir__, "streak_crm/types/agent_session_list")
    autoload :AgentStatus, ::File.join(__dir__, "streak_crm/types/agent_status")
    autoload :AgentStats, ::File.join(__dir__, "streak_crm/types/agent_stats")
    autoload :AgentStatsResponse, ::File.join(__dir__, "streak_crm/types/agent_stats_response")
    autoload :AgentTriggerBoxScope, ::File.join(__dir__, "streak_crm/types/agent_trigger_box_scope")
    autoload :AgentTriggerInboxScope, ::File.join(__dir__, "streak_crm/types/agent_trigger_inbox_scope")
    autoload :AgentTriggerMessageScope, ::File.join(__dir__, "streak_crm/types/agent_trigger_message_scope")
    autoload :BoxAssignmentChangedAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/box_assignment_changed_agent_trigger_body")
    autoload :BoxCreatedAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/box_created_agent_trigger_body")
    autoload :BoxStageChangedAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/box_stage_changed_agent_trigger_body")
    autoload :BoxUpdatedAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/box_updated_agent_trigger_body")
    autoload :IncomingMessageAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/incoming_message_agent_trigger_body")
    autoload :MentionedInCommentAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/mentioned_in_comment_agent_trigger_body")
    autoload :ScheduleAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/schedule_agent_trigger_body")
    autoload :WebhookAgentTriggerBody, ::File.join(__dir__, "streak_crm/types/webhook_agent_trigger_body")
    autoload :AgentTriggerBody, ::File.join(__dir__, "streak_crm/types/agent_trigger_body")
    autoload :AgentTriggerKind, ::File.join(__dir__, "streak_crm/types/agent_trigger_kind")
    autoload :AssigneeInput, ::File.join(__dir__, "streak_crm/types/assignee_input")
    autoload :AutofillSource, ::File.join(__dir__, "streak_crm/types/autofill_source")
    autoload :AutofillStatusType, ::File.join(__dir__, "streak_crm/types/autofill_status_type")
    autoload :BoxContactsItem, ::File.join(__dir__, "streak_crm/types/box_contacts_item")
    autoload :BoxOrganizationsItem, ::File.join(__dir__, "streak_crm/types/box_organizations_item")
    autoload :BoxAutofillStatus, ::File.join(__dir__, "streak_crm/types/box_autofill_status")
    autoload :CalculationStatus, ::File.join(__dir__, "streak_crm/types/calculation_status")
    autoload :BoxFormulaField, ::File.join(__dir__, "streak_crm/types/box_formula_field")
    autoload :BoxFieldValue, ::File.join(__dir__, "streak_crm/types/box_field_value")
    autoload :BoxStageHistoryEntry, ::File.join(__dir__, "streak_crm/types/box_stage_history_entry")
    autoload :InvalidationType, ::File.join(__dir__, "streak_crm/types/invalidation_type")
    autoload :ValidationErrorType, ::File.join(__dir__, "streak_crm/types/validation_error_type")
    autoload :BoxViolation, ::File.join(__dir__, "streak_crm/types/box_violation")
    autoload :Box, ::File.join(__dir__, "streak_crm/types/box")
    autoload :BoxContactLinkBody, ::File.join(__dir__, "streak_crm/types/box_contact_link_body")
    autoload :BoxFieldInput, ::File.join(__dir__, "streak_crm/types/box_field_input")
    autoload :BoxOrganizationLinkBody, ::File.join(__dir__, "streak_crm/types/box_organization_link_body")
    autoload :BoxBatchUpdateBody, ::File.join(__dir__, "streak_crm/types/box_batch_update_body")
    autoload :BoxField, ::File.join(__dir__, "streak_crm/types/box_field")
    autoload :BoxFieldBatchUpdateBodyValue, ::File.join(__dir__, "streak_crm/types/box_field_batch_update_body_value")
    autoload :BoxFieldBatchUpdateBody, ::File.join(__dir__, "streak_crm/types/box_field_batch_update_body")
    autoload :BoxTimeline, ::File.join(__dir__, "streak_crm/types/box_timeline")
    autoload :CaseSortByOption, ::File.join(__dir__, "streak_crm/types/case_sort_by_option")
    autoload :ColoredIconName, ::File.join(__dir__, "streak_crm/types/colored_icon_name")
    autoload :ColoredIcon, ::File.join(__dir__, "streak_crm/types/colored_icon")
    autoload :ColoredIconBodyIcon, ::File.join(__dir__, "streak_crm/types/colored_icon_body_icon")
    autoload :ColoredIconBody, ::File.join(__dir__, "streak_crm/types/colored_icon_body")
    autoload :CommentMentionBody, ::File.join(__dir__, "streak_crm/types/comment_mention_body")
    autoload :CommentReactionBody, ::File.join(__dir__, "streak_crm/types/comment_reaction_body")
    autoload :ContactLink, ::File.join(__dir__, "streak_crm/types/contact_link")
    autoload :OrganizationLink, ::File.join(__dir__, "streak_crm/types/organization_link")
    autoload :Contact, ::File.join(__dir__, "streak_crm/types/contact")
    autoload :ContactKeyBatch, ::File.join(__dir__, "streak_crm/types/contact_key_batch")
    autoload :ContactLinkInput, ::File.join(__dir__, "streak_crm/types/contact_link_input")
    autoload :ContactPage, ::File.join(__dir__, "streak_crm/types/contact_page")
    autoload :FieldType, ::File.join(__dir__, "streak_crm/types/field_type")
    autoload :TeamDropdownItem, ::File.join(__dir__, "streak_crm/types/team_dropdown_item")
    autoload :TeamDropdownSettingsUpdate, ::File.join(__dir__, "streak_crm/types/team_dropdown_settings_update")
    autoload :TeamTagItem, ::File.join(__dir__, "streak_crm/types/team_tag_item")
    autoload :TeamTagSettingsUpdate, ::File.join(__dir__, "streak_crm/types/team_tag_settings_update")
    autoload :DirectoryFieldBody, ::File.join(__dir__, "streak_crm/types/directory_field_body")
    autoload :DirectoryFieldValueUpdateBody, ::File.join(__dir__, "streak_crm/types/directory_field_value_update_body")
    autoload :EmailSharing, ::File.join(__dir__, "streak_crm/types/email_sharing")
    autoload :FileType, ::File.join(__dir__, "streak_crm/types/file_type")
    autoload :InviteStatus, ::File.join(__dir__, "streak_crm/types/invite_status")
    autoload :ListIndicator, ::File.join(__dir__, "streak_crm/types/list_indicator")
    autoload :NotificationChannel, ::File.join(__dir__, "streak_crm/types/notification_channel")
    autoload :OperationResponse, ::File.join(__dir__, "streak_crm/types/operation_response")
    autoload :Organization, ::File.join(__dir__, "streak_crm/types/organization")
    autoload :OrganizationLinkInput, ::File.join(__dir__, "streak_crm/types/organization_link_input")
    autoload :OrganizationPage, ::File.join(__dir__, "streak_crm/types/organization_page")
    autoload :ParticipantRole, ::File.join(__dir__, "streak_crm/types/participant_role")
    autoload :PipelineAutofillSource, ::File.join(__dir__, "streak_crm/types/pipeline_autofill_source")
    autoload :PipelineAiSettings, ::File.join(__dir__, "streak_crm/types/pipeline_ai_settings")
    autoload :PipelineConditionalCheck, ::File.join(__dir__, "streak_crm/types/pipeline_conditional_check")
    autoload :PipelineDropdownItem, ::File.join(__dir__, "streak_crm/types/pipeline_dropdown_item")
    autoload :PipelineDropdownSettings, ::File.join(__dir__, "streak_crm/types/pipeline_dropdown_settings")
    autoload :PipelineTagItem, ::File.join(__dir__, "streak_crm/types/pipeline_tag_item")
    autoload :PipelineTagSettings, ::File.join(__dir__, "streak_crm/types/pipeline_tag_settings")
    autoload :PipelineField, ::File.join(__dir__, "streak_crm/types/pipeline_field")
    autoload :PipelinePermission, ::File.join(__dir__, "streak_crm/types/pipeline_permission")
    autoload :PipelinePermissionSet, ::File.join(__dir__, "streak_crm/types/pipeline_permission_set")
    autoload :PipelineSharingEntry, ::File.join(__dir__, "streak_crm/types/pipeline_sharing_entry")
    autoload :PipelineStageColor, ::File.join(__dir__, "streak_crm/types/pipeline_stage_color")
    autoload :PipelineStage, ::File.join(__dir__, "streak_crm/types/pipeline_stage")
    autoload :WorkflowTheme, ::File.join(__dir__, "streak_crm/types/workflow_theme")
    autoload :Pipeline, ::File.join(__dir__, "streak_crm/types/pipeline")
    autoload :PipelineFieldAiSettingsUpdate, ::File.join(__dir__, "streak_crm/types/pipeline_field_ai_settings_update")
    autoload :PipelineFieldCreate, ::File.join(__dir__, "streak_crm/types/pipeline_field_create")
    autoload :PipelineFieldDropdownItemUpdate, ::File.join(__dir__, "streak_crm/types/pipeline_field_dropdown_item_update")
    autoload :PipelineFieldDropdownSettingsUpdate, ::File.join(__dir__, "streak_crm/types/pipeline_field_dropdown_settings_update")
    autoload :PipelineFieldTagItemUpdate, ::File.join(__dir__, "streak_crm/types/pipeline_field_tag_item_update")
    autoload :PipelineFieldTagSettingsUpdate, ::File.join(__dir__, "streak_crm/types/pipeline_field_tag_settings_update")
    autoload :PipelinePermissionInput, ::File.join(__dir__, "streak_crm/types/pipeline_permission_input")
    autoload :PipelinePermissionSetInput, ::File.join(__dir__, "streak_crm/types/pipeline_permission_set_input")
    autoload :PipelineSharingEntryInput, ::File.join(__dir__, "streak_crm/types/pipeline_sharing_entry_input")
    autoload :ReminderStatus, ::File.join(__dir__, "streak_crm/types/reminder_status")
    autoload :Role, ::File.join(__dir__, "streak_crm/types/role")
    autoload :SnippetType, ::File.join(__dir__, "streak_crm/types/snippet_type")
    autoload :SearchBoxResult, ::File.join(__dir__, "streak_crm/types/search_box_result")
    autoload :SearchContactResult, ::File.join(__dir__, "streak_crm/types/search_contact_result")
    autoload :SearchOrganizationResult, ::File.join(__dir__, "streak_crm/types/search_organization_result")
    autoload :SearchResults, ::File.join(__dir__, "streak_crm/types/search_results")
    autoload :SearchResponse, ::File.join(__dir__, "streak_crm/types/search_response")
    autoload :SnippetTemplate, ::File.join(__dir__, "streak_crm/types/snippet_template")
    autoload :Snippet, ::File.join(__dir__, "streak_crm/types/snippet")
    autoload :TaskStatus, ::File.join(__dir__, "streak_crm/types/task_status")
    autoload :TaskAction, ::File.join(__dir__, "streak_crm/types/task_action")
    autoload :Task, ::File.join(__dir__, "streak_crm/types/task")
    autoload :TeamACLEntry, ::File.join(__dir__, "streak_crm/types/team_acl_entry")
    autoload :TeamBasedPermissions, ::File.join(__dir__, "streak_crm/types/team_based_permissions")
    autoload :TeamDropdownSettings, ::File.join(__dir__, "streak_crm/types/team_dropdown_settings")
    autoload :TeamTagSettings, ::File.join(__dir__, "streak_crm/types/team_tag_settings")
    autoload :TeamField, ::File.join(__dir__, "streak_crm/types/team_field")
    autoload :TeamFieldSettings, ::File.join(__dir__, "streak_crm/types/team_field_settings")
    autoload :TeamMember, ::File.join(__dir__, "streak_crm/types/team_member")
    autoload :Team, ::File.join(__dir__, "streak_crm/types/team")
    autoload :TeamACLEntryUpdate, ::File.join(__dir__, "streak_crm/types/team_acl_entry_update")
    autoload :TeamBasedPermissionsUpdate, ::File.join(__dir__, "streak_crm/types/team_based_permissions_update")
    autoload :TeamFieldDefinitions, ::File.join(__dir__, "streak_crm/types/team_field_definitions")
    autoload :TeamFieldUpdate, ::File.join(__dir__, "streak_crm/types/team_field_update")
    autoload :TeamFieldSettingsUpdate, ::File.join(__dir__, "streak_crm/types/team_field_settings_update")
    autoload :TeamMemberCreate, ::File.join(__dir__, "streak_crm/types/team_member_create")
    autoload :TeamMemberUpdate, ::File.join(__dir__, "streak_crm/types/team_member_update")
    autoload :TouchPointType, ::File.join(__dir__, "streak_crm/types/touch_point_type")
    autoload :TrendingBox, ::File.join(__dir__, "streak_crm/types/trending_box")
    autoload :UserType, ::File.join(__dir__, "streak_crm/types/user_type")
    autoload :User, ::File.join(__dir__, "streak_crm/types/user")
    autoload :UserSettings, ::File.join(__dir__, "streak_crm/types/user_settings")
    autoload :Visibility, ::File.join(__dir__, "streak_crm/types/visibility")
    autoload :WebHookEvent, ::File.join(__dir__, "streak_crm/types/web_hook_event")
    autoload :WebHook, ::File.join(__dir__, "streak_crm/types/web_hook")
    autoload :WebHookCreateBody, ::File.join(__dir__, "streak_crm/types/web_hook_create_body")
    autoload :ComRewardlyMailfooBoxTimelineToken, ::File.join(__dir__, "streak_crm/types/com_rewardly_mailfoo_box_timeline_token")
    autoload :BoxListResponse, ::File.join(__dir__, "streak_crm/types/box_list_response")
    autoload :TrendingBoxListResponse, ::File.join(__dir__, "streak_crm/types/trending_box_list_response")
    autoload :WebHookListResponse, ::File.join(__dir__, "streak_crm/types/web_hook_list_response")
    autoload :BoxListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/box_list_response_with_paging")
    autoload :CommentListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/comment_list_response_with_paging")
    autoload :MeetingListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/meeting_list_response_with_paging")
    autoload :PipelineListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/pipeline_list_response_with_paging")
    autoload :SnippetListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/snippet_list_response_with_paging")
    autoload :TaskListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/task_list_response_with_paging")
    autoload :TeamListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/team_list_response_with_paging")
    autoload :UserListResponseWithPaging, ::File.join(__dir__, "streak_crm/types/user_list_response_with_paging")
  end

  module Boxes
    module Types
      autoload :BoxFieldUpdateBodyValue, ::File.join(__dir__, "streak_crm/boxes/types/box_field_update_body_value")
      autoload :GetTimelineRequestDirection, ::File.join(__dir__, "streak_crm/boxes/types/get_timeline_request_direction")
      autoload :ListBoxesRequestSortBy, ::File.join(__dir__, "streak_crm/boxes/types/list_boxes_request_sort_by")
    end
  end

  module Agents
    module Types
      autoload :GetAgentSessionsRequestDirection, ::File.join(__dir__, "streak_crm/agents/types/get_agent_sessions_request_direction")
    end
  end
end
