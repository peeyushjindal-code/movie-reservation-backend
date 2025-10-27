class Movie < ApplicationRecord
    has_many :movie_languages
    has_many :ratings
end
