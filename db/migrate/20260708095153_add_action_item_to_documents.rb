class AddActionItemToDocuments < ActiveRecord::Migration[8.1]
  def change
    add_reference :documents, :action_item, null: true, foreign_key: true
  end
end
