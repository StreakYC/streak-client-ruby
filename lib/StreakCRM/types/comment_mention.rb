# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A user mention within comment text.
    class CommentMention < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :offset, -> { Integer }, optional: false, nullable: false

      field :length, -> { Integer }, optional: false, nullable: false
    end
  end
end
