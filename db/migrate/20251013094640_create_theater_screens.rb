class CreateTheaterScreens < ActiveRecord::Migration[8.0]
  def change
    create_table :theater_screens do |t|
      t.references :theater, null: false, foreign_key: true
      t.string :title
      t.integer :screen_number

      t.timestamps
    end
  end
end
