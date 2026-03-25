class ApplicationController < ActionController::API
  before_action :authenticate_request
  around_action :set_current_user

  attr_reader :current_user

  private

  # Authenticate request using JWT token
  #
  # Sets @current_user if token is valid
  # Returns 401 if token is missing or invalid
  #
  # @return [void]
  def authenticate_request
    token = extract_token_from_header
    payload = JsonWebToken.decode(token)

    if payload && payload[:user_id]
      @current_user = User.find_by(id: payload[:user_id])
      Current.user = @current_user
    end

    render_unauthorized unless @current_user
  end

  # Extract JWT token from Authorization header
  #
  # @return [String, nil]
  def extract_token_from_header
    header = request.headers["Authorization"]
    return nil unless header&.start_with?("Bearer ")

    header.split(" ").last
  end

  # Render unauthorized response
  #
  # @return [JSON]
  def render_unauthorized
    render json: { errors: [ "Not Authorized" ] }, status: :unauthorized
  end

  # Renders a resource or collection in JSON:API format.
  #
  # @param data [Object, Array<Object>] The serialized resource or array of resources to render. Should already be in JSON:API format.
  # @param status [Symbol] The HTTP status (default: :ok).
  # @return [void]
  def render_json_api(data, status = :ok)
    render json: { data: data }, status: status
  end

  # Determine whether the current request is being made by an admin user.
  #
  # @return [Boolean] true when the authenticated user has admin privileges
  def admin_request?
    current_user&.is_admin == true
  end

  # Sets the request-scoped current user for the duration of the controller action.
  #
  # Ensures `Current` attributes are cleared after the action finishes, even when
  # an exception is raised.
  #
  # @yield Executes the wrapped controller action with `Current.user` assigned
  # @return [void]
  def set_current_user
    Current.user = current_user
    yield
  ensure
    Current.reset
  end
end
