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

ActiveRecord::Schema[8.0].define(version: 2025_12_29_080040) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "horoscopes", force: :cascade do |t|
    t.bigint "zodiac_sign_id", null: false
    t.date "horoscope_date"
    t.string "day"
    t.string "love"
    t.string "general"
    t.string "health"
    t.string "career"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["zodiac_sign_id"], name: "index_horoscopes_on_zodiac_sign_id"
  end

  create_table "zodiac_signs", force: :cascade do |t|
    t.string "name"
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "horoscopes", "zodiac_signs"
end
