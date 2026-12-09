# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A custom field key and its new value.
    class BoxFieldBatchUpdateBody < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :value, -> { Streak_crm::Types::BoxFieldBatchUpdateBodyValue }, optional: true, nullable: true
    end
  end
end
