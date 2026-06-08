class RenamePostEditingTablesToPostEditings < ActiveRecord::Migration[8.1]
  def change
    rename_table :post_editing_tables, :post_editings
  end
end
