class CreateVoteCasts < ActiveRecord::Migration[7.1]
  def change
    create_table :vote_casts do |t|
      t.references :vote, foreign_key: true, null: false
      t.references :vote_option, foreign_key: true, null: false
      t.references :user, foreign_key: true, null: false

      t.timestamps
    end
    add_index :vote_casts, [:vote_id, :user_id], unique: true
  end
end
