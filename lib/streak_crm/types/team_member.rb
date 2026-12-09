# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A user and their role and invitation state within a team.
    class TeamMember < Internal::Types::Model
      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :role, -> { Streak_crm::Types::Role }, optional: false, nullable: false

      field :invite_date, -> { Integer }, optional: false, nullable: false, api_name: "inviteDate"

      field :invite_status, -> { Streak_crm::Types::InviteStatus }, optional: false, nullable: false, api_name: "inviteStatus"

      field :display_name, -> { String }, optional: true, nullable: true, api_name: "displayName"

      field :email, -> { String }, optional: true, nullable: true

      field :full_name, -> { String }, optional: true, nullable: true, api_name: "fullName"

      field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

      field :image, -> { String }, optional: true, nullable: true

      field :user_type, -> { String }, optional: true, nullable: true, api_name: "userType"

      field :email_sharing, -> { Streak_crm::Types::EmailSharing }, optional: false, nullable: false, api_name: "emailSharing"
    end
  end
end
