# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A custom text field value for a contact or organization.
    class DirectoryFieldValueUpdateBody < Internal::Types::Model
      field :value, -> { String }, optional: false, nullable: false
    end
  end
end
