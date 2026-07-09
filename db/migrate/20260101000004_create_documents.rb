class CreateDocuments < ActiveRecord::Migration[7.1]
  def change
    create_table :documents do |t|
      t.string :title, null: false
      t.text :description
      t.references :category, foreign_key: true, null: true
      t.references :uploaded_by, foreign_key: { to_table: :users }, null: false

      t.timestamps
    end
  end
end
