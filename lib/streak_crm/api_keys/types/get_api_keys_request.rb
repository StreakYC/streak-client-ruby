# frozen_string_literal: true

module Streak_crm
  module APIKeys
    module Types
      class GetAPIKeysRequest < Internal::Types::Model
        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
