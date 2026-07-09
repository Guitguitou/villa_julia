class CreateVoteOptions < ActiveRecord::Migration[7.1]
  def change
    create_table :vote_options do |t|
      t.string :label, null: false
      t.references :vote, foreign_key: true, null: false

      t.timestamps
    end
  end
end
