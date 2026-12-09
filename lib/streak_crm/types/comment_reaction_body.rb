# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class CommentReactionBody < Internal::Types::Model
      field :emoji, -> { String }, optional: false, nullable: false
    end
  end
end
