class Api::V1::RatingController < ApplicationController

  # POST /movies/:id/rating
  def rate_movie
    movie = Movie.find_by(id: params[:id])
    if movie.nil?
      render json: { errors: ['Movie not found'] }, status: :not_found
    else
      rate = Rating.new(movie_id: params[:id], user_id: @current_user.id, score: params[:rate], comment: params[:comment])
      if rate.save
        render json: { rate: rate }, status: :ok
      else
        render json: { errors: rate.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
