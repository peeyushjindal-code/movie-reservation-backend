class CreateMovies < ActiveRecord::Migration[8.0]
  def change
    create_table :movies do |t|
      t.string :title
      t.text :description
      t.string :poster
      t.string :language, array: true, default: []  # Array of strings
      t.date :release_date
      t.string :genre, array: true, default: []  # Array of strings for genres
      t.string :tags, array: true, default: []  # Array of strings for tags
      

      t.timestamps
    end
  end
end
