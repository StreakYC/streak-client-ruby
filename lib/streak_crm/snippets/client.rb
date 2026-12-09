# frozen_string_literal: true

module Streak_crm
  module Snippets
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists snippets shared with a pipeline, newest first. Omit limit to return all results.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :page
      #
      # @example
      #   client.snippets.list_pipeline_snippets(pipeline_key: "pipelineKey")
      #
      # @return [Streak_crm::Types::SnippetListResponseWithPaging]
      def list_pipeline_snippets(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/snippets",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::SnippetListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Lists accessible personal and shared snippets, newest first. Query searches names and shortcuts ignoring case.
      # Omit limit to return all results.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :query
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :page
      #
      # @example
      #   client.snippets.list_snippets
      #
      # @return [Streak_crm::Types::SnippetListResponseWithPaging]
      def list_snippets(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/snippets",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::SnippetListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a personal snippet, or shares it with the specified pipeline.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Snippets::Types::SnippetCreateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.snippets.create_snippet(snippet_name: "snippetName")
      #
      # @return [Streak_crm::Types::Snippet]
      def create_snippet(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/snippets",
          body: Streak_crm::Snippets::Types::SnippetCreateBody.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Snippet.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a personal or shared snippet the user can access.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :snippet_key
      #
      # @example
      #   client.snippets.get_snippet(snippet_key: "snippetKey")
      #
      # @return [Streak_crm::Types::Snippet]
      def get_snippet(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/snippets/#{URI.encode_uri_component(params[:snippet_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Snippet.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates the supplied fields, leaving omitted or null fields unchanged. The body format stays unchanged. Changing
      # sharing can change the snippet key; use the key in the response.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Snippets::Types::SnippetUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :snippet_key
      #
      # @example
      #   client.snippets.update_snippet(snippet_key: "snippetKey")
      #
      # @return [Streak_crm::Types::Snippet]
      def update_snippet(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Snippets::Types::SnippetUpdateBody.new(params).to_h
        non_body_param_names = %w[snippetKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/snippets/#{URI.encode_uri_component(params[:snippet_key].to_s)}",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Snippet.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a snippet the user has permission to update.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :snippet_key
      #
      # @example
      #   client.snippets.delete_snippet(snippet_key: "snippetKey")
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_snippet(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/snippets/#{URI.encode_uri_component(params[:snippet_key].to_s)}",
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
