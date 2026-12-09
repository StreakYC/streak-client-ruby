# frozen_string_literal: true

module Streak_crm
  module Users
    module Types
      class GetUserRequest < Internal::Types::Model
        field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"
      end
    end
  end
end
