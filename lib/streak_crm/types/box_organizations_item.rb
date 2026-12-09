# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A contact or organization linked to a box.
    class BoxOrganizationsItem < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :is_starred, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isStarred"

      field :is_autoboxed, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isAutoboxed"

      field :autoboxer_key, -> { String }, optional: true, nullable: true, api_name: "autoboxerKey"

      field :autoboxing_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "autoboxingTimestamp"

      field :autoboxing_source, -> { String }, optional: true, nullable: true, api_name: "autoboxingSource"
    end
  end
end
