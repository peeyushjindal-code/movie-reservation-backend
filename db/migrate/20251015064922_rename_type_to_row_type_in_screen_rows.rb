class RenameTypeToRowTypeInScreenRows < ActiveRecord::Migration[8.0]
  def change
    rename_column :screen_rows, :type, :row_type
  end
end
