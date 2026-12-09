# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class CommentMentionBody < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :offset, -> { Integer }, optional: true, nullable: false

      field :length, -> { Integer }, optional: true, nullable: false
    end
  end
end
