class RenameScreenNumberToRowNameInScreenRows < ActiveRecord::Migration[8.0]
  def change
    rename_column :screen_rows, :screen_number, :row_name
  end
end
