class Api::V1::MovieController < ApplicationController
  before_action :admin_role, only: [:add_movie, :update_movie]
  
  # POST /movies
  def add_movie
    movie = Movie.new(movie_params)
    if movie.save
      render json: { movie: movie }, status: :created
    else
      render json: { errors: movie.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /movies/:id
  def update_movie
    movie = Movie.find_by(id: params[:id])
    if movie.nil?
      render json: { errors: ['Movie not found'] }, status: :not_found
    elsif movie.update(movie_update_params)
      render json: { movie: movie }, status: :ok
    else
      render json: { errors: movie.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # GET /movies/upcoming
  def upcoming_movies
    movies = Movie.where("release_date > ?", Date.today)
    Rails.logger.debug(movies)
    if movies.empty?
      render json: { errors: ['No Upcoming Movies'] }, status: :not_found
    else
      render json: { movies: movies }, status: :ok
    end
  end

  # GET /movies/:date
  def intheater_movies
    show_times_query = ShowTime.where("show_date = ?", params[:date])

    if params[:theater_id].present?
      screen_ids = TheaterScreen.where(theater_id: params[:theater_id]).pluck(:id)
      show_times_query.where(theater_screen_id: screen_ids)
    end
    
    show_times = show_times_query.select(:movie_language_id).distinct
    if show_times.empty?
      render json: { errors: ['No active Movies'] }, status: :not_found
    else
      movie_language_ids = show_times.pluck(:movie_language_id)

      movie_languages_query = MovieLanguage.where(id: movie_language_ids)

      if params[:language_id].present?
        movie_languages_query.where(language_id: params[:language_id])
      end

      movie_languages = movie_languages_query.select(:movie_id).distinct

      if movie_languages.empty?
        render json: { errors: [No Active Movie Found] }, status: :not_found
      else
        movie_ids = movie_languages.pluck(:movie_id)
        movies = Movie.where(id: movie_ids)
        if movies.empty?
          render json: { errors: ['No Movie Found'] }, status: :not_found
        else
          render json: { movies: movies }, status: :ok
        end
      end
    end
  end

  private

  def movie_params
    params.require(:movie).permit(
      :title,
      :description,
      :poster,
      :release_date,
      genre: [],
      tags: []
    )
  end

  def movie_update_params
    params.require(:movie).permit(
      :title,
      :description,
      :poster,
      :release_date,
      genre: [],
      tags: []
    )
  end

end
