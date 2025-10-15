class CreateTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :transactions do |t|
      t.references :reservation, null: false, foreign_key: true
      t.float :amount
      t.boolean :is_refunded
      t.jsonb :payment_details, default: {}

      t.timestamps
    end
  end
end
