# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module NotificationChannel
      extend Streak_crm::Internal::Types::Enum

      EMAIL = "email"
      DESKTOP_NOTIFICATION = "desktopNotification"
    end
  end
end
