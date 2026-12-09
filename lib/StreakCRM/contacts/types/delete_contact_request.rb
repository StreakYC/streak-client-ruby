# frozen_string_literal: true

module StreakCRM
  module Contacts
    module Types
      class DeleteContactRequest < Internal::Types::Model
        field :contact_key, -> { String }, optional: false, nullable: false, api_name: "contactKey"
      end
    end
  end
end
