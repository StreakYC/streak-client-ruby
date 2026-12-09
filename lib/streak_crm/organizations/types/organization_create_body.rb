# frozen_string_literal: true

module Streak_crm
  module Organizations
    module Types
      class OrganizationCreateBody < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :get_if_existing, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "getIfExisting"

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
      end
    end
  end
end
