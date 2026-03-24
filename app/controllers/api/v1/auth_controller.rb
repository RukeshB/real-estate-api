class Api::V1::AuthController < ApplicationController
  skip_before_action :authenticate_request

  # POST /api/v1/auth/signup
  #
  # Creates a new user account.
  #
  # @param name [String] The user's name (required).
  # @param email [String] The user's email (required, must be unique).
  # @param password [String] The user's password (required).
  # @return [Hash] Serialized user object with token if successful.
  # @return [JSON] errors array if creation fails.
  # @example Request
  #   POST /api/v1/auth/signup
  #   {
  #     "name": "Rajesh Sharma",
  #     "email": "rajesh.sharma@gmail.com",
  #     "password": "password"
  #   }
  # @example Success Response
  #   HTTP 201 Created
  #   {
  #     "user": {
  #       "id": 1,
  #       "name": "Rajesh Sharma",
  #       "email": "rajesh.sharma@gmail.com",
  #       "is_admin": false,
  #       "token": "jwt.token.here"
  #     }
  #   }
  # @example Error Response
  #   HTTP 422 Unprocessable Entity
  #   {
  #     "errors": ["Email has already been taken", "Name can't be blank"]
  #   }
  def signup
    user = User.new(user_params)

    if user.save
      token = JsonWebToken.encode({ user_id: user.id, email: user.email, is_admin: user.is_admin })
      render json: { user: UserSerializer.new(user, token: token).as_json }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /api/v1/auth/login
  #
  # Authenticates a user and returns a JWT token.
  #
  # @param email [String] The user's email (required).
  # @param password [String] The user's password (required).
  # @return [Hash] Serialized user object with token if successful.
  # @return [JSON] errors array if authentication fails.
  # @example Request
  #   POST /api/v1/auth/login
  #   {
  #     "email": "rajesh.sharma@gmail.com",
  #     "password": "password"
  #   }
  # @example Success Response
  #   HTTP 200 OK
  #   {
  #     "user": {
  #       "id": 1,
  #       "name": "Rajesh Sharma",
  #       "email": "rajesh.sharma@gmail.com",
  #       "is_admin": false,
  #       "token": "jwt.token.here"
  #     }
  #   }
  # @example Error Response
  #   HTTP 401 Unauthorized
  #   {
  #     "errors": ["Invalid email or password"]
  #   }
  def login
    user = User.find_by(email: auth_params[:email])

    if user&.authenticate(auth_params[:password])
      token = JsonWebToken.encode({ user_id: user.id, email: user.email, is_admin: user.is_admin })
      render json: { user: UserSerializer.new(user, token: token).as_json }, status: :ok
    else
      render json: { errors: ["Invalid email or password"] }, status: :unauthorized
    end
  end

  private

  # Strong parameters for creating a user.
  #
  # @return [ActionController::Parameters] Permitted parameters for user creation.
  def user_params
    params.permit(:name, :email, :password)
  end

  # Strong parameters for user authentication.
  #
  # @return [ActionController::Parameters] Permitted authentication parameters.
  def auth_params
    params.permit(:email, :password)
  end
end
