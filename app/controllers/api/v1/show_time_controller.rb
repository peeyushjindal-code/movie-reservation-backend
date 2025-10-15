class Api::V1::ShowTimeController < ApplicationController
  before_action :admin_role

  # POST /theaters/:id/screen/:screen_id/movie/:movie_id/shows
  def add_show
    show_time = ShowTime.new(show_time_params)
    show_time.movie_id = params[:movie_id]
    show_time.theater_screen_id = params[:screen_id]
    if show_time.save
        show_time.show_time = DateTime.parse("#{show_time.show_date} #{show_time.show_time}")
        render json: { show_time: show_time }, status: :ok
    else
        render json: { errors: show_time.errors.full_messages }, status: :unprocessable_entity
    end
  end

  #POST /shows/:id/row/:row_id/price
  def add_row_prices
    show_time = ShowTime.find_by(id: params[:id])
    screen_row = ScreenRow.find_by(id: params[:row_id])
  
    if show_time.nil? || screen_row.nil?
      render json: { errors: "Show time or screen row not found" }, status: :not_found
    else
      screen_row.no_of_seats.times do |i|
        ShowSeat.create(
          show_time_id: show_time.id,
          screen_row_id: screen_row.id,
          seat_number: i + 1,
          is_available: true,
          price: params[:price]
        )
      end
      render json: { message: "Seats added successfully" }, status: :ok
    end
  end


  private

  def show_time_params
    params.require(:show_time).permit(:language, :show_date, :show_time)
  end

end
