class ApplicationController < ActionController::API
  before_action :authenticate_token!

  private

  def authenticate_token!
    token = request.headers['Authorization']&.split(' ')&.last

    render json: { error: 'Unauthorized' }, status: :unauthorized unless token == ENV.fetch("AUTH_TOKEN")
  end
end
