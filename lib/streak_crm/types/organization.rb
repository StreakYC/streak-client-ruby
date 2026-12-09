# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An organization shared with the team.
    class Organization < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

      field :name, -> { String }, optional: true, nullable: true

      field :other, -> { String }, optional: true, nullable: true

      field :domains, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :normalized_domains, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "normalizedDomains"

      field :industry, -> { String }, optional: true, nullable: true

      field :phone_numbers, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "phoneNumbers"

      field :addresses, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :employee_count, -> { String }, optional: true, nullable: true, api_name: "employeeCount"

      field :logo_url, -> { String }, optional: true, nullable: true, api_name: "logoURL"

      field :twitter_handle, -> { String }, optional: true, nullable: true, api_name: "twitterHandle"

      field :facebook_handle, -> { String }, optional: true, nullable: true, api_name: "facebookHandle"

      field :linkedin_handle, -> { String }, optional: true, nullable: true, api_name: "linkedinHandle"

      field :instagram_handle, -> { String }, optional: true, nullable: true, api_name: "instagramHandle"

      field :last_saved_user_key, -> { String }, optional: true, nullable: true, api_name: "lastSavedUserKey"

      field :creator_key, -> { String }, optional: true, nullable: true, api_name: "creatorKey"

      field :creation_date, -> { Integer }, optional: true, nullable: true, api_name: "creationDate"

      field :version_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "versionTimestamp"

      field :last_saved_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastSavedTimestamp"

      field :last_enrichment_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastEnrichmentTimestamp"

      field :contact_links, -> { Internal::Types::Array[Streak_crm::Types::ContactLink] }, optional: false, nullable: false, api_name: "contactLinks"

      field :org_links, -> { Internal::Types::Array[Streak_crm::Types::OrganizationLink] }, optional: false, nullable: false, api_name: "orgLinks"

      field :fields, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: false
    end
  end
end
