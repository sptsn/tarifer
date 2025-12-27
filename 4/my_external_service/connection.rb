require "rest-client"

module MyExternalService
  class Connection
    Config = { api_url: "https://my-external-service.com/" }

    def initialize
      @client = RestClient
    end

    def post(url:, body:, headers: {})
      @client.post(url, body, headers)
    end
  end
end
