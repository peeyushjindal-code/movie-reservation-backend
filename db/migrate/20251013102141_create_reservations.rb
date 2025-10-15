class CreateReservations < ActiveRecord::Migration[8.0]
  def change
    create_table :reservations do |t|
      t.references :user, null: false, foreign_key: true
      t.float :total_cost, null: false
      t.float :discount, default: 0.0 # Default to 0.0 if not provided
      t.float :tax, default: 0.0 # Default to 0.0 if not provided
      t.boolean :is_canceled, default: false

      t.timestamps
    end

    # Add a check constraint for total_cost, discount and tax to be >= 0
    execute "ALTER TABLE reservations ADD CONSTRAINT check_discount_non_negative CHECK (discount >= 0)"
    execute "ALTER TABLE reservations ADD CONSTRAINT check_tax_non_negative CHECK (tax >= 0)"
    execute "ALTER TABLE reservations ADD CONSTRAINT check_total_cost_non_negative CHECK (total_cost >= 0)"
  end
end
