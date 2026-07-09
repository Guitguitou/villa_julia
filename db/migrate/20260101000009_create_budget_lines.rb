class CreateBudgetLines < ActiveRecord::Migration[7.1]
  def change
    create_table :budget_lines do |t|
      t.string :label, null: false
      t.references :category, foreign_key: true, null: true
      t.integer :exercice, null: false # année (ex: 2026)
      t.decimal :montant_prevu, precision: 10, scale: 2, null: false, default: 0
      t.decimal :montant_reel, precision: 10, scale: 2, null: false, default: 0
      t.integer :line_type, null: false, default: 0 # 0 depense, 1 recette

      t.timestamps
    end
    add_index :budget_lines, :exercice
  end
end
