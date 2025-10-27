class ShowTime < ApplicationRecord
  belongs_to :movie_language
  belongs_to :theater_screen

  validates :show_date, presence: true
  validates :show_time, presence: true
end
