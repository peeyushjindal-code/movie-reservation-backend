class MigrateTypeToRoleInUsers < ActiveRecord::Migration[6.1]
  def up
    add_column :users, :role, :string, default: 'user', null: false

    # Copy existing values from type to role
    execute <<-SQL.squish
      UPDATE users
      SET role = type
      WHERE type IS NOT NULL
    SQL

    remove_column :users, :type
  end

  def down
    add_column :users, :type, :string

    execute <<-SQL.squish
      UPDATE users
      SET type = role
      WHERE role IS NOT NULL
    SQL

    remove_column :users, :role
  end
end
