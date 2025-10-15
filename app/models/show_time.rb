class ShowTime < ApplicationRecord
  belongs_to :movie
  belongs_to :theater_screen

  validates :language, presence: true
  validates :show_date, presence: true
  validates :show_time, presence: true
end
