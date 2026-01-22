class UsersController < ApplicationController
skip_before_action :authorize_request, only: [:create, :login]

  def create
    user = User.new(user_params)

    if user.save
      render json: {
        message: "User created successfully",
        user: user
      }
    else
      render json: {
        errors: user.errors.full_messages
      }
    end
  end

  def login
  user = User.find_by(email: params[:email])

  if user&.authenticate(params[:password])
    token = JsonWebToken.encode(user_id: user.id)

    render json: {
      message: "Login successful",
      token: token
    }
  else
    render json: {
      message: "Invalid email or password"
    }, status: :unauthorized
  end
end

def profile
  render json: {
    message: "Access granted",
    user: @current_user
  }
end



  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end