class ApplicationController < ActionController::API
  before_action :authorize_request

  def authorize_request
    header = request.headers['auth-token']
    token = header.split(' ').last if header
    begin
      decoded = JWT.decode(token, Rails.application.credentials.secret_key_base)[0]
      @current_user = User.find(decoded["user_id"])
    rescue
      render json: { errors: ['Unauthorized'] }, status: :unauthorized
    end
  end

  def admin_role
    role = @current_user[:role].strip
    if role != 'admin'
      render json: { errors: ['Unauthorized to add movie'] }, status: :unauthorized
      return
    end
  end
  
end
