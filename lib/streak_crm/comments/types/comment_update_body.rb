# frozen_string_literal: true

module Streak_crm
  module Comments
    module Types
      class CommentUpdateBody < Internal::Types::Model
        field :comment_key, -> { String }, optional: false, nullable: false, api_name: "commentKey"

        field :message, -> { String }, optional: true, nullable: true

        field :mentions, -> { Internal::Types::Array[Streak_crm::Types::CommentMentionBody] }, optional: true, nullable: true
      end
    end
  end
end
