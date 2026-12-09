# frozen_string_literal: true

module Streak_crm
  module APIKeys
    module Types
      class CreateAPIKeyRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: true, nullable: true, api_name: "teamKey"
      end
    end
  end
end
