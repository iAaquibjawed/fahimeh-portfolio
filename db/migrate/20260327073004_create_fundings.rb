class CreateFundings < ActiveRecord::Migration[8.1]
  def change
    create_table :fundings do |t|
      t.references :profile, null: false, foreign_key: true
      t.text :description
      t.string :period
      t.integer :position

      t.timestamps
    end
  end
end
