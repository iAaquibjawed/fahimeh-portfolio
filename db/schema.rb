# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_27_073749) do
  create_table "blog_entries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "excerpt"
    t.string "link_url"
    t.integer "position"
    t.integer "profile_id", null: false
    t.date "published_on"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["profile_id"], name: "index_blog_entries_on_profile_id"
  end

  create_table "fundings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "period"
    t.integer "position"
    t.integer "profile_id", null: false
    t.datetime "updated_at", null: false
    t.index ["profile_id"], name: "index_fundings_on_profile_id"
  end

  create_table "profiles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "current_research"
    t.string "department"
    t.string "email"
    t.string "full_name"
    t.string "institution_name"
    t.string "institution_url"
    t.string "msc_course_label"
    t.string "msc_course_url"
    t.string "office"
    t.text "overview"
    t.string "phone"
    t.string "photo_url"
    t.string "publications_url"
    t.text "research_summary"
    t.string "slug"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_profiles_on_slug"
  end

  create_table "research_interests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "position"
    t.integer "profile_id", null: false
    t.datetime "updated_at", null: false
    t.index ["profile_id"], name: "index_research_interests_on_profile_id"
  end

  create_table "teaching_modules", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "label"
    t.integer "position"
    t.integer "profile_id", null: false
    t.datetime "updated_at", null: false
    t.index ["profile_id"], name: "index_teaching_modules_on_profile_id"
  end

  add_foreign_key "blog_entries", "profiles"
  add_foreign_key "fundings", "profiles"
  add_foreign_key "research_interests", "profiles"
  add_foreign_key "teaching_modules", "profiles"
end
