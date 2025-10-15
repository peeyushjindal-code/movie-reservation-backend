class MigrateShowSeatBelongsToReservations < ActiveRecord::Migration[8.0]
  def change
    add_reference :show_seats, :reservation, foreign_key: true
  end
end
