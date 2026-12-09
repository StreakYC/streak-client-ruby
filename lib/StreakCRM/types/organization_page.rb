# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A page of organization records and its continuation cursor.
    class OrganizationPage < Internal::Types::Model
      field :results, -> { Internal::Types::Array[StreakCRM::Types::Organization] }, optional: false, nullable: false

      field :cursor, -> { String }, optional: true, nullable: true
    end
  end
end
