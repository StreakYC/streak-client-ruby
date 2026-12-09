# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Assignee identified by user key or email address. At least one must be provided. If both are specified, userKey
    # takes precedence.
    class AssigneeInput < Internal::Types::Model
      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :email, -> { String }, optional: true, nullable: true
    end
  end
end
