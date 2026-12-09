# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A page of contact records and its continuation cursor.
    class ContactPage < Internal::Types::Model
      field :results, -> { Internal::Types::Array[Streak_crm::Types::Contact] }, optional: false, nullable: false

      field :cursor, -> { String }, optional: true, nullable: true
    end
  end
end
