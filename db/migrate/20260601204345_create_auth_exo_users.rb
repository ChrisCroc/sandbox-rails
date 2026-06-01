class CreateAuthExoUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :auth_exo_users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false

      t.timestamps
    end

    add_index :auth_exo_users, :email, unique: true
  end
end
