# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Comment reactions grouped by emoji.
    class CommentReactionSummary < Internal::Types::Model
      field :emoji, -> { String }, optional: false, nullable: false

      field :count, -> { Integer }, optional: false, nullable: false

      field :users, -> { Internal::Types::Array[StreakCRM::Types::UserBrief] }, optional: false, nullable: false
    end
  end
end
