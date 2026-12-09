# frozen_string_literal: true

module Streak_crm
  module Contacts
    module Types
      class ContactUpdate < Internal::Types::Model
        field :contact_key, -> { String }, optional: false, nullable: false, api_name: "contactKey"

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

        field :fields, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true

        field :contact_links, -> { Internal::Types::Array[Streak_crm::Types::ContactLinkInput] }, optional: true, nullable: true, api_name: "contactLinks"

        field :org_links, -> { Internal::Types::Array[Streak_crm::Types::OrganizationLinkInput] }, optional: true, nullable: true, api_name: "orgLinks"
      end
    end
  end
end
