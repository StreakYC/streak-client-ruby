# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module Action
      extend Streak_crm::Internal::Types::Enum

      GET = "GET"
      UPDATE = "UPDATE"
      DELETE = "DELETE"
      CREATE = "CREATE"
      CHANGE_PERMISSIONS = "CHANGE_PERMISSIONS"
      CHANGE_ADMINS = "CHANGE_ADMINS"
      SET_TEAM = "SET_TEAM"
      RESTRICT_SHARING = "RESTRICT_SHARING"
      OVERRIDE_SHARING_RESTRICTION = "OVERRIDE_SHARING_RESTRICTION"
      OVERRIDE_VALIDATOR = "OVERRIDE_VALIDATOR"
      RESIZE = "RESIZE"
      HIDE = "HIDE"
      FREEZE = "FREEZE"
      OPTIONS = "OPTIONS"
      FORMAT = "FORMAT"
      ORDER = "ORDER"
      SUMMARY = "SUMMARY"
      EXPORT = "EXPORT"
      FLOW_PAUSE_RESUME = "FLOW_PAUSE_RESUME"
      FLOW_VIEW_LOGS = "FLOW_VIEW_LOGS"
      GET_BOXES = "GET_BOXES"
    end
  end
end
