# frozen_string_literal: true

module StreakCRM
  module Contacts
    class Client
      # @param client [StreakCRM::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns accessible contacts indexed by their requested keys. Missing and inaccessible contacts are omitted.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.contacts.get_contacts(request: ["string"])
      #
      # @return [Hash[String, StreakCRM::Types::Contact]]
      def get_contacts(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/contacts/batch/get",
          body: params[:request],
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::ContactKeyBatch.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns an accessible contact by key.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :contact_key
      #
      # @example
      #   client.contacts.get_contact(contact_key: "contactKey")
      #
      # @return [StreakCRM::Types::Contact]
      def get_contact(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/contacts/#{URI.encode_uri_component(params[:contact_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Contact.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Applies supplied changes. Null or omitted fields remain unchanged.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Contacts::Types::ContactUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :contact_key
      #
      # @example
      #   client.contacts.update_contact(contact_key: "contactKey")
      #
      # @return [StreakCRM::Types::Contact]
      def update_contact(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request_data = StreakCRM::Contacts::Types::ContactUpdate.new(params).to_h
        non_body_param_names = %w[contactKey]
        body = request_data.except(*non_body_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/contacts/#{URI.encode_uri_component(params[:contact_key].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Contact.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a contact and schedules cleanup of its links. A missing contact returns 404.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :contact_key
      #
      # @example
      #   client.contacts.delete_contact(contact_key: "contactKey")
      #
      # @return [StreakCRM::Types::OperationResponse]
      def delete_contact(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/contacts/#{URI.encode_uri_component(params[:contact_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::OperationResponse.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Lists contacts in stable order. Pass the returned cursor to continue; keep the same after filter across pages. A
      # full last page may be followed by an empty page.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [Integer, nil] :after
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.contacts.list_contacts(
      #     team_key: "teamKey",
      #     after: 1646870400
      #   )
      #
      # @return [StreakCRM::Types::ContactPage]
      def list_contacts(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::ContactPage.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a contact from its basic details. Links and custom fields require a subsequent update.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Contacts::Types::ContactCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [Boolean, nil] :get_if_existing
      #
      # @example
      #   client.contacts.create_contact(team_key: "teamKey")
      #
      # @return [StreakCRM::Types::Contact]
      def create_contact(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request_data = StreakCRM::Contacts::Types::ContactCreate.new(params).to_h
        non_body_param_names = %w[teamKey getIfExisting]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["getIfExisting"] = params[:get_if_existing] if params.key?(:get_if_existing)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts",
          query: query_params,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Contact.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns the team's custom contact field definitions, indexed by field key.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      #
      # @example
      #   client.contacts.list_contact_fields(team_key: "teamKey")
      #
      # @return [Hash[String, StreakCRM::Types::TeamField]]
      def list_contact_fields(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts/fields",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::TeamFieldDefinitions.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a custom contact field for a team and assigns its field key.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Types::DirectoryFieldBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      #
      # @example
      #   client.contacts.create_contact_field(
      #     team_key: "teamKey",
      #     name: "name",
      #     type: "TEXT_INPUT"
      #   )
      #
      # @return [StreakCRM::Types::TeamField]
      def create_contact_field(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[team_key]
        body_params = params.except(*path_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts/fields",
          body: StreakCRM::Types::DirectoryFieldBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::TeamField.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns one custom contact field definition for a team.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String] :field_key
      #
      # @example
      #   client.contacts.get_contact_field(
      #     team_key: "teamKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [StreakCRM::Types::TeamField]
      def get_contact_field(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::TeamField.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Replaces a custom contact field definition. Omitted optional properties are cleared.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Types::DirectoryFieldBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String] :field_key
      #
      # @example
      #   client.contacts.update_contact_field(
      #     team_key: "teamKey",
      #     field_key: "fieldKey",
      #     name: "name",
      #     type: "TEXT_INPUT"
      #   )
      #
      # @return [StreakCRM::Types::TeamField]
      def update_contact_field(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[team_key field_key]
        body_params = params.except(*path_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          body: StreakCRM::Types::DirectoryFieldBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::TeamField.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a custom contact field definition and schedules its stored values for removal.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String] :field_key
      #
      # @example
      #   client.contacts.delete_contact_field(
      #     team_key: "teamKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [StreakCRM::Types::OperationResponse]
      def delete_contact_field(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::OperationResponse.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Sets one custom text field value on a contact. An empty string clears its text.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Types::DirectoryFieldValueUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String] :contact_key
      # @option params [String] :field_key
      #
      # @example
      #   client.contacts.update_contact_field_value(
      #     team_key: "teamKey",
      #     contact_key: "contactKey",
      #     field_key: "fieldKey",
      #     value: "value"
      #   )
      #
      # @return [StreakCRM::Types::OperationResponse]
      def update_contact_field_value(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[team_key contact_key field_key]
        body_params = params.except(*path_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/contacts/#{URI.encode_uri_component(params[:contact_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          body: StreakCRM::Types::DirectoryFieldValueUpdateBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::OperationResponse.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
