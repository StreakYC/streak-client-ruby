# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Contact result returned by the v1 search endpoint.
    class SearchContactResult < Internal::Types::Model
      field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

      field :family_name, -> { String }, optional: true, nullable: true, api_name: "familyName"

      field :other, -> { String }, optional: true, nullable: true

      field :key, -> { String }, optional: true, nullable: true

      field :title, -> { String }, optional: true, nullable: true

      field :addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: true

      field :email_addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailAddresses"

      field :phone_numbers, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "phoneNumbers"
    end
  end
end
