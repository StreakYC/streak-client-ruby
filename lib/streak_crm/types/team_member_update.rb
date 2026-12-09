# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # One member in a complete team-roster replacement.
    class TeamMemberUpdate < Internal::Types::Model
      field :user_key, -> { String }, optional: true, nullable: true, api_name: "userKey"

      field :email, -> { String }, optional: true, nullable: true

      field :role, -> { String }, optional: true, nullable: true

      field :invite_status, -> { String }, optional: true, nullable: true, api_name: "inviteStatus"

      field :email_sharing, -> { String }, optional: true, nullable: true, api_name: "emailSharing"
    end
  end
end
