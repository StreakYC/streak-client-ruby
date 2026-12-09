# frozen_string_literal: true

module StreakCRM
  module PipelineStages
    class Client
      # @param client [StreakCRM::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns the pipeline's stages keyed by stage key.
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
      #   client.pipeline_stages.list_stages(pipeline_key: "pipelineKey")
      #
      # @return [Hash[String, StreakCRM::Types::PipelineStage]]
      def list_stages(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          StreakCRM::Internal::Types::Utils.coerce(Internal::Types::Hash[String, StreakCRM::Types::PipelineStage], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a stage at the end of the pipeline's stage order.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::PipelineStages::Types::PipelineStageCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.pipeline_stages.create_stage(
      #     pipeline_key: "pipelineKey",
      #     name: "name"
      #   )
      #
      # @return [StreakCRM::Types::PipelineStage]
      def create_stage(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request_data = StreakCRM::PipelineStages::Types::PipelineStageCreate.new(params).to_h
        non_body_param_names = %w[pipelineKey]
        body = request_data.except(*non_body_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages",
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
          (response.body.to_s.empty? ? nil : StreakCRM::Types::PipelineStage.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a stage in a pipeline.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String] :stage_key
      #
      # @example
      #   client.pipeline_stages.get_stage(
      #     pipeline_key: "pipelineKey",
      #     stage_key: "stageKey"
      #   )
      #
      # @return [StreakCRM::Types::PipelineStage]
      def get_stage(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages/#{URI.encode_uri_component(params[:stage_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise StreakCRM::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : StreakCRM::Types::PipelineStage.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates the supplied stage name or colors.
      #
      # @param request_options [Hash]
      # @param params [StreakCRM::PipelineStages::Types::PipelineStageUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String] :stage_key
      #
      # @example
      #   client.pipeline_stages.update_stage(
      #     pipeline_key: "pipelineKey",
      #     stage_key: "stageKey"
      #   )
      #
      # @return [StreakCRM::Types::PipelineStage]
      def update_stage(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request_data = StreakCRM::PipelineStages::Types::PipelineStageUpdate.new(params).to_h
        non_body_param_names = %w[pipelineKey stageKey]
        body = request_data.except(*non_body_param_names)

        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages/#{URI.encode_uri_component(params[:stage_key].to_s)}",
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
          (response.body.to_s.empty? ? nil : StreakCRM::Types::PipelineStage.load(response.body))
        else
          error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes an empty stage. The final stage in a pipeline cannot be deleted.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String] :stage_key
      #
      # @example
      #   client.pipeline_stages.delete_stage(
      #     pipeline_key: "pipelineKey",
      #     stage_key: "stageKey"
      #   )
      #
      # @return [StreakCRM::Types::OperationResponse]
      def delete_stage(request_options: {}, **params)
        params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
        request = StreakCRM::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages/#{URI.encode_uri_component(params[:stage_key].to_s)}",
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
