# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A list of Box(s).
    class BoxListResponse < Internal::Types::Model
      field :results, -> { Internal::Types::Array[Streak_crm::Types::Box] }, optional: false, nullable: false
    end
  end
end
