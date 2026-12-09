# Streak Ruby Library

[![fern shield](https://img.shields.io/badge/%F0%9F%8C%BF-Built%20with%20Fern-brightgreen)](https://buildwithfern.com?utm_source=github&utm_medium=github&utm_campaign=readme&utm_source=Streak492862%2FRuby)

The Streak Ruby library provides convenient access to the Streak APIs from Ruby.

## Table of Contents

- [Reference](#reference)
- [Usage](#usage)
- [Errors](#errors)
- [Advanced](#advanced)
  - [Retries](#retries)
  - [Timeouts](#timeouts)
  - [Additional Headers](#additional-headers)
  - [Additional Query Parameters](#additional-query-parameters)
  - [Additional Body Properties](#additional-body-properties)
- [Contributing](#contributing)

## Reference

A full reference for this library is available [here](./reference.md).

## Usage

Instantiate and use the client with the following:

```ruby
require "streak_crm"

client = Streak_crm::Client.new(token: "<token>")

client.boxes.update_box(box_key: "boxKey")
```

## Errors

Failed API calls will raise errors that can be rescued from granularly.

```ruby
require "streak_crm"

client = Streak_crm::Client.new(
    base_url: "https://example.com"
)

begin
    result = client.boxes.update_box
rescue Streak_crm::Errors::TimeoutError
    puts "API didn't respond before our timeout elapsed"
rescue Streak_crm::Errors::ConnectionError => e
    puts "Could not reach the API (connection refused, reset, DNS or TLS failure): #{e.message}"
rescue Streak_crm::Errors::ServiceUnavailableError
    puts "API returned status 503, is probably overloaded, try again later"
rescue Streak_crm::Errors::ServerError
    puts "API returned some other 5xx status, this is probably a bug"
rescue Streak_crm::Errors::ResponseError => e
    puts "API returned an unexpected status other than 5xx: #{e.code} #{e.message}"
rescue Streak_crm::Errors::ApiError => e
    puts "Some other error occurred when calling the API: #{e.message}"
end
```

## Advanced

### Retries

The SDK is instrumented with automatic retries. A request will be retried as long as the request is deemed
retryable and the number of retry attempts has not grown larger than the configured retry limit (default: 2).

A request is deemed retryable when any of the following HTTP status codes is returned:

- [408](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/408) (Timeout)
- [429](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/429) (Too Many Requests)
- [500](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/500) (Internal Server Error)
- [502](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/502) (Bad Gateway)
- [503](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/503) (Service Unavailable)
- [504](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/504) (Gateway Timeout)
- 521, 522, 524 (Cloudflare origin errors)


Use the `max_retries` option to configure this behavior.

```ruby
require "streak_crm"

client = Streak_crm::Client.new(
    base_url: "https://example.com",
    max_retries: 3  # Configure max retries (default is 2)
)
```

### Timeouts

The SDK defaults to a 60 second timeout. Use the `timeout` option to configure this behavior.

```ruby
require "streak_crm"

# Set the default timeout (in seconds) for every request made by the client.
client = Streak_crm::Client.new(
    base_url: "https://example.com",
    timeout: 30
)

# Override the timeout for an individual request.
response = client.boxes.update_box(
    ...,
    request_options: { timeout_in_seconds: 10 }
)
```

### Additional Headers

If you would like to send additional headers as part of the request, use the `additional_headers` request option.

```ruby
require "streak_crm"

response = client.boxes.update_box(
    ...,
    request_options: {
        additional_headers: {
            "X-Custom-Header" => "custom-value"
        }
    }
)
```

### Additional Query Parameters

If you would like to send additional query parameters as part of the request, use the `additional_query_parameters` request option.

```ruby
require "streak_crm"

response = client.boxes.update_box(
    ...,
    request_options: {
        additional_query_parameters: {
            "custom_param" => "custom-value"
        }
    }
)
```

### Additional Body Properties

If you would like to send additional body properties as part of the request, use the `additional_body_parameters` request option.
Properties are merged into the serialized request body using their API (wire-format) names and override any field the SDK sets with the same name. If the endpoint has no body, one is created from these properties, except for GET and HEAD requests, which are always sent without a body (the properties are ignored).
This applies to JSON and form-urlencoded requests; it is not applied to multipart (file upload) requests.

```ruby
require "streak_crm"

response = client.boxes.update_box(
    ...,
    request_options: {
        additional_body_parameters: {
            "custom_field" => "custom-value"
        }
    }
)
```

## Contributing

While we value open-source contributions to this SDK, this library is generated programmatically.
Additions made directly to this library would have to be moved over to our generation code,
otherwise they would be overwritten upon the next generated release. Feel free to open a PR as
a proof of concept, but know that we will not be able to merge it as-is. We suggest opening
an issue first to discuss with us!

On the other hand, contributions to the README are always very welcome!
