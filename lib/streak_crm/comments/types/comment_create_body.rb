# frozen_string_literal: true

module Streak_crm
  module Comments
    module Types
      class CommentCreateBody < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :message, -> { String }, optional: false, nullable: false

        field :mentions, -> { Internal::Types::Array[Streak_crm::Types::CommentMentionBody] }, optional: true, nullable: true

        field :parent, -> { String }, optional: true, nullable: true

        field :search_for_at_mentions, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "searchForAtMentions"

        field :disable_notifications, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "disableNotifications"
      end
    end
  end
end
