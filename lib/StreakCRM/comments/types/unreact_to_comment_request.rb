# frozen_string_literal: true

module StreakCRM
  module Comments
    module Types
      class UnreactToCommentRequest < Internal::Types::Model
        field :comment_key, -> { String }, optional: false, nullable: false, api_name: "commentKey"

        field :body, -> { StreakCRM::Types::CommentReactionBody }, optional: false, nullable: false
      end
    end
  end
end
