class Api::V1::AuthController < ApplicationController 
  skip_before_action :authorize_request, only: [:signup, :login, :forgot_password, :reset_password]

  # POST /signup
  def signup
    user = User.new(user_params)
    if user.save
      token = encode_token(user_id: user.id)
      render json: { user: user, token: token }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /login
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = encode_token(user_id: user.id)
      render json: { token: token, user: user }, status: :ok
    else
      render json: { errors: ['Invalid email or password'] }, status: :unauthorized
    end
  end

  # POST /forgot_password
  def forgot_password
    user = User.find_by(email: params[:email])
    if user
      user.update(otp: generate_otp, otp_verified: false)
      # call function to Send OTP via email/SMS here
      render json: { message: 'OTP sent to your email/phone' }, status: :ok
    else
      render json: { errors: ['Email not found'] }, status: :not_found
    end
  end

  # POST /reset_password
  def reset_password
    user = User.find_by(email: params[:email], otp: params[:otp])
    if user && !user.otp_verified
      if params[:password].present?
        user.password = params[:password]
        user.otp_verified = true
        user.otp = nil
        if user.save
          render json: { message: 'Password reset successfully' }, status: :ok
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      else
        render json: { errors: ['Password cannot be blank'] }, status: :bad_request
      end
    else
      render json: { errors: ['Invalid OTP or already verified'] }, status: :unauthorized
    end
  end

  private

  def user_params
    params.permit(:email, :phone_number, :password, :role)
  end

  def encode_token(payload)
    JWT.encode(payload, Rails.application.credentials.secret_key_base)
  end

  def generate_otp
    rand(100000..999999).to_s
  end

end
