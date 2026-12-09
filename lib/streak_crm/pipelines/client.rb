# frozen_string_literal: true

module Streak_crm
  module Pipelines
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns the fields in a pipeline in their stored order.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.pipelines.list_fields(pipeline_key: "pipelineKey")
      #
      # @return [Array[Streak_crm::Types::PipelineField]]
      def list_fields(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/fields",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Streak_crm::Internal::Types::Utils.coerce(Internal::Types::Array[Streak_crm::Types::PipelineField], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a field by its key within a pipeline.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String] :field_key
      #
      # @example
      #   client.pipelines.get_field(
      #     pipeline_key: "pipelineKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::PipelineField]
      def get_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates a field's name, default value, options, or AI settings.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Pipelines::Types::PipelineFieldUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String] :field_key
      # @option params [Boolean, nil] :add_only
      #
      # @example
      #   client.pipelines.update_field(
      #     pipeline_key: "pipelineKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::PipelineField]
      def update_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Pipelines::Types::PipelineFieldUpdate.new(params).to_h
        non_body_param_names = %w[pipelineKey fieldKey addOnly]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["addOnly"] = params[:add_only] if params.key?(:add_only)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a custom field and clears the value from all the pipeline's boxes.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String] :field_key
      #
      # @example
      #   client.pipelines.delete_field(
      #     pipeline_key: "pipelineKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v1/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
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

      # Lists pipelines accessible to the current user.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :sort_by
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :page
      #
      # @example
      #   client.pipelines.list_pipelines
      #
      # @return [Streak_crm::Types::PipelineListResponseWithPaging]
      def list_pipelines(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["sortBy"] = params[:sort_by] if params.key?(:sort_by)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/pipelines",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a basic pipeline.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Pipelines::Types::PipelineCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.pipelines.create_pipeline(
      #     name: "name",
      #     team_key: "teamKey",
      #     stages: ["stages"]
      #   )
      #
      # @return [Streak_crm::Types::Pipeline]
      def create_pipeline(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines",
          body: Streak_crm::Pipelines::Types::PipelineCreate.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Pipeline.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a pipeline by key.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.pipelines.get_pipeline(pipeline_key: "pipelineKey")
      #
      # @return [Streak_crm::Types::Pipeline]
      def get_pipeline(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Pipeline.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates the supplied Pipeline fields. Omitted fields remain unchanged.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Pipelines::Types::PipelineUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.pipelines.update_pipeline(pipeline_key: "pipelineKey")
      #
      # @return [Streak_crm::Types::Pipeline]
      def update_pipeline(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Pipelines::Types::PipelineUpdate.new(params).to_h
        non_body_param_names = %w[pipelineKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Pipeline.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes an empty pipeline.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.pipelines.delete_pipeline(pipeline_key: "pipelineKey")
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_pipeline(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}",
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

      # Creates a custom field in a pipeline.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Types::PipelineFieldCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.pipelines.create_field(
      #     pipeline_key: "pipelineKey",
      #     name: "name",
      #     type: "TEXT_INPUT"
      #   )
      #
      # @return [Streak_crm::Types::PipelineField]
      def create_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[pipeline_key]
        body_params = params.except(*path_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/fields",
          body: Streak_crm::Types::PipelineFieldCreate.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
