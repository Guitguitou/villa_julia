class CreateDeadlines < ActiveRecord::Migration[7.1]
  def change
    create_table :deadlines do |t|
      t.string :title, null: false
      t.text :description
      t.date :date, null: false
      t.integer :deadline_type, null: false, default: 4 # 0 contrat,1 assurance,2 ag,3 garantie,4 autre
      t.boolean :recurring, null: false, default: false
      t.references :category, foreign_key: true, null: true
      t.references :document, foreign_key: true, null: true
      t.references :created_by, foreign_key: { to_table: :users }, null: false

      t.timestamps
    end
    add_index :deadlines, :date
  end
end
