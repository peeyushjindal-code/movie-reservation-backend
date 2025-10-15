class Api::V1::UsersController < ApplicationController

  # PUT /user
  def update
    if @current_user.update(user_update_params)
      render json: { user: @current_user }, status: :ok
    else
      render json: { errors: @current_user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_update_params
    params.permit(:email, :phone_number, :password, :role)
  end

end
