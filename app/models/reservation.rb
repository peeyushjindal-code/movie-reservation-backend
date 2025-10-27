class Reservation < ApplicationRecord
  belongs_to :show_seat
  belongs_to :user
  has_many :show_seats
  has_many :transactions
end
