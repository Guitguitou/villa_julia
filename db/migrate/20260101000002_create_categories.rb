class CreateCategories < ActiveRecord::Migration[7.1]
  def change
    create_table :categories do |t|
      t.string :name, null: false
      t.string :color, default: "#d97b3f" # terracotta par défaut

      t.timestamps
    end
    add_index :categories, :name, unique: true
  end
end
