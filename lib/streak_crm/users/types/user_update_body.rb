# frozen_string_literal: true

module Streak_crm
  module Users
    module Types
      class UserUpdateBody < Internal::Types::Model
        field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

        field :timezone_id, -> { String }, optional: true, nullable: true, api_name: "timezoneId"

        field :first_name, -> { String }, optional: true, nullable: true, api_name: "firstName"

        field :last_name, -> { String }, optional: true, nullable: true, api_name: "lastName"

        field :avatar_icon, -> { Streak_crm::Types::ColoredIconBody }, optional: true, nullable: true, api_name: "avatarIcon"

        field :automatically_send_invoice_emails, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "automaticallySendInvoiceEmails"

        field :emails_to_send_invoice_to, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "emailsToSendInvoiceTo"

        field :customer_specified_invoice_data, -> { String }, optional: true, nullable: true, api_name: "customerSpecifiedInvoiceData"
      end
    end
  end
end
