class Reservation < ApplicationRecord
  belongs_to :show_seat
  belongs_to :user
end
