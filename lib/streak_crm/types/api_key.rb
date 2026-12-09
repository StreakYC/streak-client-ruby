# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class APIKey < Internal::Types::Model
      field :api_key, -> { String }, optional: false, nullable: false, api_name: "apiKey"

      field :key, -> { String }, optional: false, nullable: false

      field :creation_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "creationTimestamp"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"

      field :key_type, -> { Streak_crm::Types::APIKeyType }, optional: false, nullable: false, api_name: "keyType"

      field :team_key, -> { String }, optional: true, nullable: true, api_name: "teamKey"
    end
  end
end
