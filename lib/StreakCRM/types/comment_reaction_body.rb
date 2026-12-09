# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class CommentReactionBody < Internal::Types::Model
      field :emoji, -> { String }, optional: false, nullable: false
    end
  end
end
