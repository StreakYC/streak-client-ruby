# frozen_string_literal: true

module Streak_crm
  module APIKeys
    module Types
      class DeleteAPIKeyRequest < Internal::Types::Model
        field :api_key_key, -> { String }, optional: false, nullable: false, api_name: "apiKeyKey"
      end
    end
  end
end
