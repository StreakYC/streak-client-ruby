# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Fields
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
        #   client.pipelines.fields.list(pipeline_key: "pipelineKey")
        #
        # @return [Array[Streak_crm::Types::PipelineField]]
        def list(request_options: {}, **params)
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
        #   client.pipelines.fields.get(
        #     pipeline_key: "pipelineKey",
        #     field_key: "fieldKey"
        #   )
        #
        # @return [Streak_crm::Types::PipelineField]
        def get(request_options: {}, **params)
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
        # @param params [Streak_crm::Pipelines::Fields::Types::PipelineFieldUpdate]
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
        #   client.pipelines.fields.update(
        #     pipeline_key: "pipelineKey",
        #     field_key: "fieldKey"
        #   )
        #
        # @return [Streak_crm::Types::PipelineField]
        def update(request_options: {}, **params)
          params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
          request_data = Streak_crm::Pipelines::Fields::Types::PipelineFieldUpdate.new(params).to_h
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
        #   client.pipelines.fields.delete(
        #     pipeline_key: "pipelineKey",
        #     field_key: "fieldKey"
        #   )
        #
        # @return [Streak_crm::Types::OperationResponse]
        def delete(request_options: {}, **params)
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
        #   client.pipelines.fields.create(
        #     pipeline_key: "pipelineKey",
        #     name: "name",
        #     type: "TEXT_INPUT"
        #   )
        #
        # @return [Streak_crm::Types::PipelineField]
        def create(request_options: {}, **params)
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
end
