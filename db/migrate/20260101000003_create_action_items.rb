class CreateActionItems < ActiveRecord::Migration[7.1]
  def change
    create_table :action_items do |t|
      t.string :title, null: false
      t.text :description
      t.integer :status, null: false, default: 0 # 0 a_faire, 1 en_cours, 2 termine
      t.integer :priority, null: false, default: 1 # 0 basse, 1 normale, 2 haute
      t.date :due_date
      t.references :category, foreign_key: true, null: true
      t.references :assigned_to, foreign_key: { to_table: :users }, null: true
      t.references :created_by, foreign_key: { to_table: :users }, null: false

      t.timestamps
    end
    add_index :action_items, :status
  end
end
