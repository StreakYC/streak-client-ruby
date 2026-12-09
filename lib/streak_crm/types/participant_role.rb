# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ParticipantRole
      extend Streak_crm::Internal::Types::Enum

      FROM = "FROM"
      TO = "TO"
      CC = "CC"
      BCC = "BCC"
    end
  end
end
