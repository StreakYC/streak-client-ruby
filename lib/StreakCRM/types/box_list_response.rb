# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A list of Box(s).
    class BoxListResponse < Internal::Types::Model
      field :results, -> { Internal::Types::Array[StreakCRM::Types::Box] }, optional: false, nullable: false
    end
  end
end
