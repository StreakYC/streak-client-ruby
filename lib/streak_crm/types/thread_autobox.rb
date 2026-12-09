# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An automatic boxing rule linked to a thread.
    class ThreadAutobox < Internal::Types::Model
      field :thread_gmail_id, -> { String }, optional: true, nullable: true, api_name: "threadGmailId"

      field :autobox_type, -> { String }, optional: true, nullable: true, api_name: "autoboxType"

      field :sender_email_or_domain, -> { String }, optional: true, nullable: true, api_name: "senderEmailOrDomain"

      field :creator_key, -> { String }, optional: true, nullable: true, api_name: "creatorKey"
    end
  end
end
