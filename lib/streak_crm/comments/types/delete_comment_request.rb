# frozen_string_literal: true

module Streak_crm
  module Comments
    module Types
      class DeleteCommentRequest < Internal::Types::Model
        field :comment_key, -> { String }, optional: false, nullable: false, api_name: "commentKey"
      end
    end
  end
end
