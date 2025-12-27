module MyExternalService
  class Api
    include Routes

    def initialize
      @connection = Connection.new
    end

    def foo(body:)
      @connection.post(url: foo_url, body:, headers: { "Content-Type" => "application/json" })
    end
  end
end