# frozen_string_literal: true

module Streak_crm
  module Webhooks
    module Types
      class WebHookUpdateBody < Internal::Types::Model
        field :web_hook_key, -> { String }, optional: false, nullable: false, api_name: "webHookKey"

        field :event, -> { String }, optional: true, nullable: true

        field :target_url, -> { String }, optional: true, nullable: true, api_name: "targetUrl"

        field :token, -> { String }, optional: true, nullable: true
      end
    end
  end
end
