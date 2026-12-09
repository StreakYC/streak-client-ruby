# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A user to add when creating a team.
    class TeamMemberCreate < Internal::Types::Model
      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :email, -> { String }, optional: true, nullable: true
    end
  end
end
