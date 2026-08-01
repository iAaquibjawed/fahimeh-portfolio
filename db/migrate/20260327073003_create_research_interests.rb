class CreateResearchInterests < ActiveRecord::Migration[8.1]
  def change
    create_table :research_interests do |t|
      t.references :profile, null: false, foreign_key: true
      t.string :name
      t.integer :position

      t.timestamps
    end
  end
end
