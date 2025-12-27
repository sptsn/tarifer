class UsersController < ApplicationController
  skip_before_action :authenticate_token!, only: [:create]

  def index
    users = User.all
    render json: users.map { |user| serialize_user(user) }
  end

  def show
    user = User.find(params[:id])
    render json: serialize_user(user)
  end

  def create
    user = User.new(user_params)

    if user.save
      render json: { user: serialize_user(user) }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    user = User.find(params[:id])

    if user.update(user_params)
      render json: serialize_user(user)
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    user = User.find(params[:id])
    user.destroy

    head :no_content
  end

  private

  def serialize_user(user)
    user.as_json(only: [:id, :email])
  end

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
