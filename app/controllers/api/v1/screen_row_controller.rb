class Api::V1::ScreenRowController < ApplicationController
  before_action :admin_role

  # POST /theaters/:id/screens/:screen_id/rows
  def add_screen_rows
    screen_row = ScreenRow.new(theater_screen_row_params)
    screen_row.theater_screen_id = params[:screen_id]
    if screen_row.save
        render json: { theater_screen_row: screen_row }, status: :ok
    else
        render json: { errors: screen_row.errors.full_messages }, status: :unprocessable_entity
    end
  end


  private

  def theater_screen_row_params
    params.require(:theater_screen_row).permit(:row_name, :no_of_seats, :row_type, arrange_patterns: [])
  end
end
