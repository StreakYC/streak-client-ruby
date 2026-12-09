# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A relationship to an organization.
    class OrganizationLinkInput < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :is_magic_linked, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isMagicLinked"

      field :creation_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "creationTimestamp"
    end
  end
end
