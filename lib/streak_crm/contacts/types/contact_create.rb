# frozen_string_literal: true

module Streak_crm
  module Contacts
    module Types
      class ContactCreate < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :get_if_existing, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "getIfExisting"

        field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

        field :family_name, -> { String }, optional: true, nullable: true, api_name: "familyName"

        field :title, -> { String }, optional: true, nullable: true

        field :other, -> { String }, optional: true, nullable: true

        field :email_addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailAddresses"

        field :phone_numbers, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "phoneNumbers"

        field :addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: true

        field :domains, -> { Internal::Types::Array[String] }, optional: true, nullable: true

        field :twitter_handle, -> { String }, optional: true, nullable: true, api_name: "twitterHandle"

        field :facebook_handle, -> { String }, optional: true, nullable: true, api_name: "facebookHandle"

        field :linkedin_handle, -> { String }, optional: true, nullable: true, api_name: "linkedinHandle"

        field :instagram_handle, -> { String }, optional: true, nullable: true, api_name: "instagramHandle"

        field :photo_url, -> { String }, optional: true, nullable: true, api_name: "photoUrl"
      end
    end
  end
end
