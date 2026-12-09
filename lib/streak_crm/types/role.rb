# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module Role
      extend Streak_crm::Internal::Types::Enum

      MEMBER = "Member"
      OWNER = "Owner"
      PAYER_ONLY = "PayerOnly"
      ARCHIVE_ONLY = "ArchiveOnly"
    end
  end
end
