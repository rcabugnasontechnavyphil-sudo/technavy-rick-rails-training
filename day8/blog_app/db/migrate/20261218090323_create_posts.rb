class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.text :body, null: false
      t.string :author_name, null: false
      t.boolean :published, null: false, default: true

      t.timestamps
    end
  end
end
