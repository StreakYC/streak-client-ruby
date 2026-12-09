# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A custom text field value for a contact or organization.
    class DirectoryFieldValueUpdateBody < Internal::Types::Model
      field :value, -> { String }, optional: false, nullable: false
    end
  end
end
