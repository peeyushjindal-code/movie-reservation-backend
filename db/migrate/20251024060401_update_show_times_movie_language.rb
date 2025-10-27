class UpdateShowTimesMovieLanguage < ActiveRecord::Migration[8.0]
  def change
    # Remove old movie reference and language column
    remove_reference :show_times, :movie, foreign_key: true
    remove_column :show_times, :language, :string

    # Add new movie_language reference
    add_reference :show_times, :movie_language, null: true, foreign_key: true
  end
end
