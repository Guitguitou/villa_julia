class CreateQuestions < ActiveRecord::Migration[7.1]
  def change
    create_table :questions do |t|
      t.string :title, null: false
      t.text :body, null: false
      t.integer :status, null: false, default: 0 # 0 ouverte, 1 repondue, 2 fermee
      t.references :asked_by, foreign_key: { to_table: :users }, null: false

      t.timestamps
    end
    add_index :questions, :status
  end
end
