class Api::V1::MovieLanguagesController < ApplicationController
  before_action :set_movie_language, only: %i[ show update destroy ]

  # GET /movie_languages
  def index
    @movie_languages = MovieLanguage.all

    render json: @movie_languages
  end

  # GET /movie_languages/1
  def show
    render json: @movie_language
  end

  # POST /movie_languages
  def create
    @movie_language = MovieLanguage.new(movie_language_params)

    if @movie_language.save
      render json: @movie_language, status: :created, location: @movie_language
    else
      render json: @movie_language.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /movie_languages/1
  def update
    if @movie_language.update(movie_language_params)
      render json: @movie_language
    else
      render json: @movie_language.errors, status: :unprocessable_content
    end
  end

  # DELETE /movie_languages/1
  def destroy
    @movie_language.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_movie_language
      @movie_language = MovieLanguage.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def movie_language_params
      params.expect(movie_language: [ :language, :movie, :subtitle_enabled, :subtitle_language ])
    end
end
