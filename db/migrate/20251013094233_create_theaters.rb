class CreateTheaters < ActiveRecord::Migration[8.0]
  def change
    create_table :theaters do |t|
      t.string :title
      t.text :description
      t.string :poster
      t.string :location
      t.float :lat
      t.float :long
      t.string :map_url
      t.string :state
      t.string :city
      t.string :country
      t.string :address

      t.timestamps
    end


    # Adding indexes for frequently queried fields
    add_index :theaters, :city
    add_index :theaters, :state
    add_index :theaters, :country
    add_index :theaters, [:lat, :long] # For geospatial search optimizations
  end
end
