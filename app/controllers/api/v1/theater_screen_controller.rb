class Api::V1::TheaterScreenController < ApplicationController
  before_action :admin_role

  # POST /theaters/:id/screens
  def add_screens
    screen = TheaterScreen.new(theater_screen_params)
    screen.theater_id = params[:id]
    if screen.save
        render json: { theater_screen: screen }, status: :ok
    else
        render json: { errors: screen.errors.full_messages }, status: :unprocessable_entity
    end
  end


  private

  def theater_screen_params
    params.require(:theater_screen).permit(:title, :screen_number)
  end

end
