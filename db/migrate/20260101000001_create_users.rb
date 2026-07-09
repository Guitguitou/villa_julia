class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :name, null: false
      t.integer :role, null: false, default: 1 # 0 = conseil_syndical, 1 = copropriétaire
      t.string :lot_number
      t.string :phone

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
