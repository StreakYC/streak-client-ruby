# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # One user to assign to a box or task. The user must have access to the pipeline. Provide userKey or email. If you
    # provide both, userKey takes precedence.
    class AssigneeInput < Internal::Types::Model
      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :email, -> { String }, optional: true, nullable: true
    end
  end
end
