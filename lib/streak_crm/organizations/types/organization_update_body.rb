# frozen_string_literal: true

module Streak_crm
  module Organizations
    module Types
      class OrganizationUpdateBody < Internal::Types::Model
        field :organization_key, -> { String }, optional: false, nullable: false, api_name: "organizationKey"

        field :name, -> { String }, optional: true, nullable: true

        field :other, -> { String }, optional: true, nullable: true

        field :domains, -> { Internal::Types::Array[String] }, optional: true, nullable: true

        field :industry, -> { String }, optional: true, nullable: true

        field :phone_numbers, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "phoneNumbers"

        field :addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: true

        field :employee_count, -> { String }, optional: true, nullable: true, api_name: "employeeCount"

        field :logo_url, -> { String }, optional: true, nullable: true, api_name: "logoURL"

        field :twitter_handle, -> { String }, optional: true, nullable: true, api_name: "twitterHandle"

        field :facebook_handle, -> { String }, optional: true, nullable: true, api_name: "facebookHandle"

        field :linkedin_handle, -> { String }, optional: true, nullable: true, api_name: "linkedinHandle"

        field :instagram_handle, -> { String }, optional: true, nullable: true, api_name: "instagramHandle"

        field :contact_links, -> { Internal::Types::Array[Streak_crm::Types::ContactLinkInput] }, optional: true, nullable: true, api_name: "contactLinks"

        field :org_links, -> { Internal::Types::Array[Streak_crm::Types::OrganizationLinkInput] }, optional: true, nullable: true, api_name: "orgLinks"

        field :fields, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true
      end
    end
  end
end
