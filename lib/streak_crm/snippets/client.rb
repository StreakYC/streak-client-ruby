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

      # Lists the reusable email templates shared with one pipeline, newest first. Use this to find a team's standard
      # replies, such as a sales follow-up or a candidate invitation. Personal snippets and templates from other
      # pipelines are excluded. Results include the original email body. Use limit to keep responses small. Start at
      # page 0 and increment page with the same limit while hasNextPage is true. Omitting limit returns every match.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [Boolean, nil] :include_template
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
        query_params["includeTemplate"] = params[:include_template] if params.key?(:include_template)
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

      # Finds reusable Gmail templates in the user's personal snippets and pipelines they can access. Search by name,
      # shortcut or a phrase from the email. Name and shortcut matches come first, then subject matches, then body
      # matches. Use the returned key to read, edit or delete a snippet. Use limit to keep responses small. Start at
      # page 0 and increment page with the same limit while hasNextPage is true. Omitting limit returns every match.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Boolean, nil] :include_template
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
        query_params["includeTemplate"] = params[:include_template] if params.key?(:include_template)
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

      # Saves a reusable email template for Gmail, such as a follow-up or introduction. Give it a name so the user can
      # find it, and optionally a shortcut to insert it while composing. The subject and body can contain variables for
      # personalization. Omit pipelineKey for a personal snippet or supply it to share with that pipeline. Each call
      # creates a separate template and sends no email.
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

      # Reads a saved Gmail template. Use template.bodyText to read the message, template.bodyHtml for a formatted draft
      # and snippetText to edit the saved body in its original format. Check template.variables for placeholders to fill
      # when drafting. For example, in 'Hi {{contact_givenName|there}}', use the contact's first name if known or
      # 'there' otherwise. Reading a snippet leaves the placeholders intact and sends no email.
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

      # Edits a saved Gmail template for future use. Changes to a shared snippet affect everyone using it in the
      # pipeline. Omitted or null fields keep their values. To edit the body, read the snippet first and replace
      # snippetText in its existing format. To share it, set partOfPipeline to true and supply pipelineKey. To make it
      # personal, set partOfPipeline to false and omit pipelineKey. Changing sharing can change the snippet key. Use the
      # key in the response for subsequent calls.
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

      # Deletes a saved email template the user can edit. Deleting a shared snippet removes it for everyone who uses it
      # in that pipeline. To keep the template for personal use, change its sharing instead. Deleting a snippet leaves
      # previously sent emails intact.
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
