module MyExternalService
  module Routes
    def foo_url
      to_url("api/v1/foo")
    end

    private

    def to_url(path)
      File.join(Connection::Config[:api_url], path)
    end
  end
end
