# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A message source in a unified thread.
    class ThreadMessageSource < Internal::Types::Model
      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :message_id, -> { String }, optional: true, nullable: true, api_name: "messageId"

      field :thread_id, -> { String }, optional: true, nullable: true, api_name: "threadId"

      field :has_oauth, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "hasOauth"

      field :visibility, -> { String }, optional: true, nullable: true

      field :gid, -> { String }, optional: true, nullable: true
    end
  end
end
