# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Basic identity and profile details for a user.
    class UserBrief < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :email, -> { String }, optional: true, nullable: true

      field :display_name, -> { String }, optional: true, nullable: true, api_name: "displayName"

      field :full_name, -> { String }, optional: true, nullable: true, api_name: "fullName"

      field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

      field :avatar_url, -> { String }, optional: true, nullable: true, api_name: "avatarUrl"
    end
  end
end
