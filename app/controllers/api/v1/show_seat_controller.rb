class Api::V1::ShowSeatController < ApplicationControllers

  # GET /seats/available/:show_time_id
  def available_seat
    current_online_user_for_show = Rails.cache.fetch("show_time_#{params[:show_time_id]}")
    current_online_user_for_show.push(@current_user.id)
    Rails.cache.write("show_time_#{params[:show_time_id]}", current_online_user_for_show)
    seats = ShowSeat.where(show_time_id: params[:show_time_id], is_available: true)
    if seats.empty?
      render json: { errors: ['House full'] }, status: :not_found
    else
      render json: { seats: seats }, status: :ok
    end
  end

  # POST /seats/select/:show_time_id
  def select_seat
    seat = ShowSeat.where(show_time_id: params[:show_time_id], screen_row_id: params[:screen_row_id], seat_number: params[:seat_number])
    if seat.empty?
      render json: { status: 'error', message: 'Seat not found' }, status: :not_found
    else
      if seat.is_available? && seat.is_selected == false
          seat.update(is_selected: true, is_available: false, select_at: Time.now, selected_by_id: @current_user.id)
          online_users_for_show_time = Rails.cache.fetch("show_time_#{params[:show_time_id]}")
          online_users_for_show_time.each do |user_id|
              ActionCable.server.broadcast "#{user_id}_#{params[:show_time_id]}", {message: 'Seat selected by another user', event: 'seat_selected', seat_number: params[:seat_number], screen_row_id: params[:screen_row_id]}
          end
          render json: { status: 'success', message: 'Successfully Selected' }, status: :ok
      else
          render json: { status: 'error', message: 'Seat already selected or unavailable' }, status: :conflict
      end
    end
  end

  # POST /seats/unselect/:show_time_id
  def unselect_seat
    seat = ShowSeat.where(show_time_id: params[:show_time_id], screen_row_id: params[:screen_row_id], seat_number: params[:seat_number], is_selected: true, selected_by_id: @current_user.id)
    if seat.empty?
      render json: { errors: ['Seat not selected by user'] }, status: :not_found
    else
      seat.update(is_selected: false, is_available: true, select_at: nil, selected_by_id: nil)
      online_users_for_show_time = Rails.cache.fetch("show_time_#{params[:show_time_id]}")
      online_users_for_show_time.each do |user_id|
          ActionCable.server.broadcast "#{user_id}_#{params[:show_time_id]}", {message: 'Seat unselected by user', event: 'seat_unselected', seat_number: params[:seat_number], screen_row_id: params[:screen_row_id]}
      end
      render json: { message: "Successfully Unselected" }, status: :ok
    end
  end

  # GET /seats/viewers/remove/:show_time_id
  def remove_user_from_show_time
    online_users_for_show_time = Rails.cache.fetch("show_time_#{params[:show_time_id]}")
    online_users_for_show_time.delete(@current_user.id)
    Rails.cache.write("show_time_#{params[:show_time_id]}", online_users_for_show_time)
    render json: { message: "Successfully Removed User from Show Time" }, status: :ok
  end

end
