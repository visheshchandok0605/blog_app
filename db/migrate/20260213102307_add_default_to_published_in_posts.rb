class AddDefaultToPublishedInPosts < ActiveRecord::Migration[8.1]
  def change
    change_column_default :posts, :published, false
  end
end
