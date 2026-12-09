# frozen_string_literal: true

module StreakCRM
  module Webhooks
    module Types
      class DeleteWebHookRequest < Internal::Types::Model
        field :web_hook_key, -> { String }, optional: false, nullable: false, api_name: "webHookKey"
      end
    end
  end
end
