# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Comment reactions grouped by emoji.
    class CommentReactionSummary < Internal::Types::Model
      field :emoji, -> { String }, optional: false, nullable: false

      field :count, -> { Integer }, optional: false, nullable: false

      field :users, -> { Internal::Types::Array[Streak_crm::Types::UserBrief] }, optional: false, nullable: false
    end
  end
end
