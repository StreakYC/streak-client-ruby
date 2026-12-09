# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A draft email an external agent created on a box on behalf of a user.
    class SharedDraft < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :draft_id, -> { String }, optional: false, nullable: false, api_name: "draftId"

      field :thread_id, -> { String }, optional: false, nullable: false, api_name: "threadId"

      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :agent_user_key, -> { String }, optional: false, nullable: false, api_name: "agentUserKey"

      field :for_user_key, -> { String }, optional: false, nullable: false, api_name: "forUserKey"

      field :is_reply, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isReply"

      field :status, -> { StreakCRM::Types::Status }, optional: false, nullable: false

      field :subject, -> { String }, optional: true, nullable: true

      field :snippet, -> { String }, optional: true, nullable: true

      field :participants, -> { Internal::Types::Array[StreakCRM::Types::ThreadParticipant] }, optional: false, nullable: false

      field :creation_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"
    end
  end
end
