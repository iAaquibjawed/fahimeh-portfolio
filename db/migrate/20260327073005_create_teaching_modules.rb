class CreateTeachingModules < ActiveRecord::Migration[8.1]
  def change
    create_table :teaching_modules do |t|
      t.references :profile, null: false, foreign_key: true
      t.string :label
      t.integer :position

      t.timestamps
    end
  end
end
