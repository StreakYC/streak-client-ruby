# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # One tag configured for a team tag field.
    class TeamTagItem < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :tag, -> { String }, optional: false, nullable: false
    end
  end
end
