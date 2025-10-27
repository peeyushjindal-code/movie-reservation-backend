require "test_helper"

class MovieLanguagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @movie_language = movie_languages(:one)
  end

  test "should get index" do
    get movie_languages_url, as: :json
    assert_response :success
  end

  test "should create movie_language" do
    assert_difference("MovieLanguage.count") do
      post movie_languages_url, params: { movie_language: { language: @movie_language.language, movie: @movie_language.movie, subtitle_enabled: @movie_language.subtitle_enabled, subtitle_language: @movie_language.subtitle_language } }, as: :json
    end

    assert_response :created
  end

  test "should show movie_language" do
    get movie_language_url(@movie_language), as: :json
    assert_response :success
  end

  test "should update movie_language" do
    patch movie_language_url(@movie_language), params: { movie_language: { language: @movie_language.language, movie: @movie_language.movie, subtitle_enabled: @movie_language.subtitle_enabled, subtitle_language: @movie_language.subtitle_language } }, as: :json
    assert_response :success
  end

  test "should destroy movie_language" do
    assert_difference("MovieLanguage.count", -1) do
      delete movie_language_url(@movie_language), as: :json
    end

    assert_response :no_content
  end
end
