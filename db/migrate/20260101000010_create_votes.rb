class CreateVotes < ActiveRecord::Migration[7.1]
  def change
    create_table :votes do |t|
      t.string :title, null: false
      t.text :description
      t.integer :status, null: false, default: 0 # 0 ouvert, 1 ferme
      t.datetime :deadline_at
      t.references :created_by, foreign_key: { to_table: :users }, null: false

      t.timestamps
    end
  end
end
