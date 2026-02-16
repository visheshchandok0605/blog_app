class AddMigrationHelpers < ActiveRecord::Migration[8.1]
  def change
    rename_column :posts, :title, :heading
    add_index :posts, :published
    remove_column :posts, :content
    change_column :posts, :title, :string, null: false
  end
end
