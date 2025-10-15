class MigrateShowSeatSelectedKeyAdd < ActiveRecord::Migration[8.0]
  def change
    add_column :show_seats, :is_selected, :boolean, default: false, null: false
    add_column :show_seats, :select_at, :datetime, null: true
    add_reference :show_seats, :selected_by, foreign_key: { to_table: :users }
  end
end
