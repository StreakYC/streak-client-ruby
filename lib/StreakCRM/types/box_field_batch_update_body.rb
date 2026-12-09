# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A custom field key and its new value.
    class BoxFieldBatchUpdateBody < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :value, -> { StreakCRM::Types::BoxFieldBatchUpdateBodyValue }, optional: true, nullable: true
    end
  end
end
