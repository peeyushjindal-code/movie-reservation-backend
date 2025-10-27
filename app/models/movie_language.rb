class MovieLanguage < ApplicationRecord
    belongs_to :language
    belongs_to :movie
    has_many :show_times
end
