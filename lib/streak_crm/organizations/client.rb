# frozen_string_literal: true

module Streak_crm
  module Organizations
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns organizations keyed by their organization keys. Missing and inaccessible organizations are omitted.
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
      #   client.organizations.get_organizations(request: ["string"])
      #
      # @return [Hash[String, Streak_crm::Types::Organization]]
      def get_organizations(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/organizations/batch/get",
          body: params[:request],
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Streak_crm::Internal::Types::Utils.coerce(Internal::Types::Hash[String, Streak_crm::Types::Organization], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns an organization accessible to the current user, including custom fields and relationships.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :organization_key
      #
      # @example
      #   client.organizations.get_organization(organization_key: "organizationKey")
      #
      # @return [Streak_crm::Types::Organization]
      def get_organization(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/organizations/#{URI.encode_uri_component(params[:organization_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Organization.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates an organization. Omitted and null properties are unchanged. Supplied lists replace existing lists,
      # subject to field validation.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Organizations::Types::OrganizationUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :organization_key
      #
      # @example
      #   client.organizations.update_organization(organization_key: "organizationKey")
      #
      # @return [Streak_crm::Types::Organization]
      def update_organization(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Organizations::Types::OrganizationUpdateBody.new(params).to_h
        non_body_param_names = %w[organizationKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/organizations/#{URI.encode_uri_component(params[:organization_key].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Organization.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes an organization and schedules removal of its relationships and box links.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :organization_key
      #
      # @example
      #   client.organizations.delete_organization(organization_key: "organizationKey")
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_organization(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/organizations/#{URI.encode_uri_component(params[:organization_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::OperationResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns organizations in a team, ordered by key. Pass the returned cursor to retrieve the next page.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.organizations.list_organizations(team_key: "teamKey")
      #
      # @return [Streak_crm::Types::OrganizationPage]
      def list_organizations(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::OrganizationPage.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates an organization in a team. Available enrichment data may fill missing details. Provide a name or at
      # least one domain. Set custom fields and relationships in a subsequent update.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Organizations::Types::OrganizationCreateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [Boolean, nil] :get_if_existing
      #
      # @example
      #   client.organizations.create_organization(team_key: "teamKey")
      #
      # @return [Streak_crm::Types::Organization]
      def create_organization(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Organizations::Types::OrganizationCreateBody.new(params).to_h
        non_body_param_names = %w[teamKey getIfExisting]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["getIfExisting"] = params[:get_if_existing] if params.key?(:get_if_existing)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations",
          query: query_params,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Organization.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns the team's custom organization field definitions, indexed by field key.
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
      #   client.organizations.list_organization_fields(team_key: "teamKey")
      #
      # @return [Hash[String, Streak_crm::Types::TeamField]]
      def list_organization_fields(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations/fields",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TeamFieldDefinitions.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a custom organization field for a team and assigns its field key.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Types::DirectoryFieldBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      #
      # @example
      #   client.organizations.create_organization_field(
      #     team_key: "teamKey",
      #     name: "name",
      #     type: "TEXT_INPUT"
      #   )
      #
      # @return [Streak_crm::Types::TeamField]
      def create_organization_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[team_key]
        body_params = params.except(*path_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations/fields",
          body: Streak_crm::Types::DirectoryFieldBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TeamField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns one custom organization field definition for a team.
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
      #   client.organizations.get_organization_field(
      #     team_key: "teamKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::TeamField]
      def get_organization_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TeamField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Replaces a custom organization field definition. Omitted optional properties are cleared.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Types::DirectoryFieldBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String] :field_key
      #
      # @example
      #   client.organizations.update_organization_field(
      #     team_key: "teamKey",
      #     field_key: "fieldKey",
      #     name: "name",
      #     type: "TEXT_INPUT"
      #   )
      #
      # @return [Streak_crm::Types::TeamField]
      def update_organization_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[team_key field_key]
        body_params = params.except(*path_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          body: Streak_crm::Types::DirectoryFieldBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TeamField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a custom organization field definition and schedules its stored values for removal.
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
      #   client.organizations.delete_organization_field(
      #     team_key: "teamKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_organization_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::OperationResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Sets one custom text field value on an organization. An empty string clears its text.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Types::DirectoryFieldValueUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      # @option params [String] :organization_key
      # @option params [String] :field_key
      #
      # @example
      #   client.organizations.update_organization_field_value(
      #     team_key: "teamKey",
      #     organization_key: "organizationKey",
      #     field_key: "fieldKey",
      #     value: "value"
      #   )
      #
      # @return [Streak_crm::Types::OperationResponse]
      def update_organization_field_value(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[team_key organization_key field_key]
        body_params = params.except(*path_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/organizations/#{URI.encode_uri_component(params[:organization_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          body: Streak_crm::Types::DirectoryFieldValueUpdateBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::OperationResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
