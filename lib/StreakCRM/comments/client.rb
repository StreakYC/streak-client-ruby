# frozen_string_literal: true

module StreakCRM
  module Comments
    class Client
      # @param client [StreakCRM::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists comments on a box
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.comments.get_comments(box_key: "boxKey")
      #
      # @return [StreakCRM::Types::CommentListResponseWithPaging]
      def get_comments(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/comments",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::CommentListResponseWithPaging.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a comment on a box
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Comments::Types::CommentCreateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.comments.create_comment(
      #     box_key: "boxKey",
      #     message: "message"
      #   )
      #
      # @return [StreakCRM::Types::Comment]
      def create_comment(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request_data = StreakCRM::Comments::Types::CommentCreateBody.new(params).to_h
        non_body_param_names = %w[boxKey]
        body = request_data.except(*non_body_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/comments",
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
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Comment.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a comment by key
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :comment_key
      #
      # @example
      #   client.comments.get_comment(comment_key: "commentKey")
      #
      # @return [StreakCRM::Types::Comment]
      def get_comment(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/comments/#{URI.encode_uri_component(params[:comment_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Comment.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates a comment by key
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Comments::Types::CommentUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :comment_key
      #
      # @example
      #   client.comments.update_comment(comment_key: "commentKey")
      #
      # @return [StreakCRM::Types::Comment]
      def update_comment(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request_data = StreakCRM::Comments::Types::CommentUpdateBody.new(params).to_h
        non_body_param_names = %w[commentKey]
        body = request_data.except(*non_body_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/comments/#{URI.encode_uri_component(params[:comment_key].to_s)}",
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
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Comment.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a comment by key
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :comment_key
      #
      # @example
      #   client.comments.delete_comment(comment_key: "commentKey")
      #
      # @return [StreakCRM::Types::OperationResponse]
      def delete_comment(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/comments/#{URI.encode_uri_component(params[:comment_key].to_s)}",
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

      # Adds an emoji reaction to a comment
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Types::CommentReactionBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :comment_key
      #
      # @example
      #   client.comments.react_to_comment(
      #     comment_key: "commentKey",
      #     emoji: "emoji"
      #   )
      #
      # @return [StreakCRM::Types::Comment]
      def react_to_comment(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[comment_key]
        body_params = params.except(*path_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/comments/#{URI.encode_uri_component(params[:comment_key].to_s)}/react",
          body: StreakCRM::Types::CommentReactionBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Comment.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Removes an emoji reaction from a comment
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::Types::CommentReactionBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :comment_key
      #
      # @example
      #   client.comments.unreact_to_comment(
      #     comment_key: "commentKey",
      #     emoji: "emoji"
      #   )
      #
      # @return [StreakCRM::Types::Comment]
      def unreact_to_comment(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[comment_key]
        body_params = params.except(*path_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/comments/#{URI.encode_uri_component(params[:comment_key].to_s)}/unreact",
          body: StreakCRM::Types::CommentReactionBody.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::Comment.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
