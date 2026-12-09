# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module Role
      extend StreakCRM::Internal::Types::Enum

      MEMBER = "Member"
      OWNER = "Owner"
      PAYER_ONLY = "PayerOnly"
      ARCHIVE_ONLY = "ArchiveOnly"
    end
  end
end
