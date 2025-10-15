class CreateShowTimes < ActiveRecord::Migration[8.0]
  def change
    create_table :show_times do |t|
      t.references :movie, null: false, foreign_key: true
      t.references :theater_screen, null: false, foreign_key: true
      t.string :language
      t.date :show_date
      t.time :show_time

      t.timestamps
    end
  end
end
