class CreateShowSeats < ActiveRecord::Migration[8.0]
  def change
    create_table :show_seats do |t|
      t.references :show_time, null: false, foreign_key: true
      t.references :screen_row, null: false, foreign_key: true
      t.integer :seat_number
      t.boolean :is_available
      t.float :price

      t.timestamps
    end
  end
end
