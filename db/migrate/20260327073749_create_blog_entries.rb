class CreateBlogEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :blog_entries do |t|
      t.references :profile, null: false, foreign_key: true
      t.string :title
      t.text :excerpt
      t.string :link_url
      t.date :published_on
      t.integer :position

      t.timestamps
    end
  end
end
