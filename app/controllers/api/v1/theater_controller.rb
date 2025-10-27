class Api::V1::TheaterController < ApplicationController
  before_action :admin_role, only: [:add_theater, :update_theater]

  # POST /theaters
  def add_theater
    theater = Theater.new(theater_params)
    if theater.save
      render json: { theater: theater }, status: :created
    else
      render json: { errors: theater.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /theaters/:id
  def update_theater
    theater = Theater.find_by(id: params[:id])  # Corrected to find theater by id
    if theater.nil?
      render json: { errors: ['Theater not found'] }, status: :not_found
    elsif theater.update(theater_update_params)
      render json: { theater: theater }, status: :ok
    else
      render json: { errors: theater.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # GET /theaters/:lat/:long
  def near_theaters
    query = <<-SQL
        SELECT *, 
               (6371 * acos(cos(radians(#{params[:lat]})) * cos(radians(lat)) * cos(radians(long) - radians(#{params[:long]})) + sin(radians(#{params[:lat]})) * sin(radians(lat)))) AS distance_in_km
        FROM theaters
        WHERE (6371 * acos(cos(radians(#{params[:lat]})) * cos(radians(lat)) * cos(radians(long) - radians(#{params[:long]})) + sin(radians(#{params[:lat]})) * sin(radians(lat)))) <= 10
        ORDER BY distance_in_km
    SQL
    theaters = Theater.find_by_sql(query)
    if theaters.empty?
      render json: { errors: ['No Theater near to you'] }, status: :not_found
    else
      render json: { theaters: theaters.map { |t| t.attributes.merge('distance_in_km' => t.distance_in_km.to_f.round(0)) } }, status: :ok
    end
  end

  # GET /theaters/:date
  def theater_have_movies
    show_times_query = ShowTime.where("show_date = ?", params[:date])

    if params[:movie_id].present?
      movie_languages = MovieLanguage.where(movie_id: params[:movie_id])
      if movie_languages.empty?
        # do nothing
      else
        movie_language_ids = movie_languages.pluck(:id)
        show_times_query.where(movie_language_id: movie_language_ids)
      end
    end
    
    theater_screen_ids = show_times_query.pluck(:theater_screen_id)
    if theater_screen_ids.empty?
      render json: { errors: ['No Theater have actively showing movies'] }, status: :not_found
    else
      theater_ids = TheaterScreen.where(id: theater_screen_ids).select(:theater_id).distinct.pluck(:theater_id)

      theaters = Theater.where(id: theater_ids)
      if theaters.empty?
        render json: { errors: ['No Theater found'] }, status: :not_found
      else
        render json: { theaters: theaters }, status: :ok
      end
    end
  end

  private

  def theater_params
    params.require(:theater).permit(:title, :description, :poster, :map_url, :location, :state, :city, :country, :address, :lat, :long)
  end

  def theater_update_params
    params.require(:theater).permit(:title, :description, :poster, :map_url, :location, :state, :city, :country, :address, :lat, :long)
  end
end
