# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module ParticipantRole
      extend StreakCRM::Internal::Types::Enum

      FROM = "FROM"
      TO = "TO"
      CC = "CC"
      BCC = "BCC"
    end
  end
end
