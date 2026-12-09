# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # An organization linked to a box.
    class BoxOrganizationLinkBody < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :is_starred, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isStarred"

      field :is_autoboxed, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isAutoboxed"
    end
  end
end
