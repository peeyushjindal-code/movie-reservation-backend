class ShowSeat < ApplicationRecord
  belongs_to :show_time
  belongs_to :screen_row
end
