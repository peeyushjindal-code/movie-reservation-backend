class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email
      t.string :phone_number
      t.string :password_digest
      t.string :otp
      t.boolean :otp_verified
      t.string :type

      t.timestamps
    end
  end
end
