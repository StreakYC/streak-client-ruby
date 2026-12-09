# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Organization result returned by the v1 search endpoint.
    class SearchOrganizationResult < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: true

      field :other, -> { String }, optional: true, nullable: true

      field :key, -> { String }, optional: true, nullable: true

      field :industry, -> { String }, optional: true, nullable: true

      field :employee_count, -> { String }, optional: true, nullable: true, api_name: "employeeCount"

      field :logo_url, -> { String }, optional: true, nullable: true, api_name: "logoURL"

      field :normalized_domains, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "normalizedDomains"

      field :domains, -> { Internal::Types::Array[String] }, optional: true, nullable: true

      field :addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: true
    end
  end
end
