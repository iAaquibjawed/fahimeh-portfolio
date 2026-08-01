class CreateProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :profiles do |t|
      t.string :full_name
      t.string :title
      t.string :department
      t.string :email
      t.string :phone
      t.string :office
      t.text :overview
      t.text :research_summary
      t.text :current_research
      t.string :publications_url
      t.string :institution_name
      t.string :institution_url
      t.string :msc_course_label
      t.string :msc_course_url
      t.string :slug

      t.timestamps
    end
    add_index :profiles, :slug
  end
end
