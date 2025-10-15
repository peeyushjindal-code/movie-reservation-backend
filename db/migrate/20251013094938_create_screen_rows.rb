class CreateScreenRows < ActiveRecord::Migration[8.0]
  def change
    create_table :screen_rows do |t|
      t.references :theater_screen, null: false, foreign_key: true
      t.string :screen_number
      t.integer :no_of_seats
      t.string :type
      t.integer :arrange_patterns, array: true, default: []

      t.timestamps
    end
  end
end
