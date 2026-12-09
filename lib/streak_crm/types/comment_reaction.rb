# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An individual emoji reaction to a comment.
    class CommentReaction < Internal::Types::Model
      field :emoji, -> { String }, optional: false, nullable: false

      field :timestamp, -> { Integer }, optional: false, nullable: false

      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"
    end
  end
end
