class Api::V1::ReservationController < ApplicationController

    # POST /reservations/:show_time_id
    def create_reservation
        selectedSeats = ShowSeat.where(show_time_id: params[:show_time_id], is_selected: true, selected_by_id: @current_user.id)
        if selectedSeats.empty?
            render json: { errors: ['No seats selected'] }, status: :unprocessable_entity
        end
        totalCost = selectedSeats.sum(:price)
        reservation = Reservation.new(user_id: @current_user.id, total_cost: totalCost, discount: params[:discount], tax: params[:tax])
        if reservation.save
            Transaction.create(reservation_id: reservation.id, amount: totalCost, payment_details: params[:payment_details])
            # capture payment if autocapture is not enabled
            render json: { reservation: reservation }, status: :created
        else
            Rails.logger.error("Reservation creation failed: #{reservation.errors.full_messages}")
            # refund payment if autocapture is enabled else not capture
            render json: { errors: reservation.errors.full_messages }, status: :unprocessable_entity
        end
    end
end
