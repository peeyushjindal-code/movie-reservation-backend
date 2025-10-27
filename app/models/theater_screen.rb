class TheaterScreen < ApplicationRecord
  belongs_to :theater
  has_many :show_times
  has_many :screen_rows
end
