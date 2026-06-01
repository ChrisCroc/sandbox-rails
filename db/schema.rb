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

ActiveRecord::Schema[8.1].define(version: 2026_06_01_204345) do
  create_table "auth_exo_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_auth_exo_users_on_email", unique: true
  end

  create_table "garments", force: :cascade do |t|
    t.string "clothing_type"
    t.string "color"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "size"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_garments_on_user_id"
  end

  create_table "outfit_garments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "garment_id", null: false
    t.integer "outfit_id", null: false
    t.datetime "updated_at", null: false
    t.index ["garment_id"], name: "index_outfit_garments_on_garment_id"
    t.index ["outfit_id"], name: "index_outfit_garments_on_outfit_id"
  end

  create_table "outfits", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_outfits_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "username"
  end

  add_foreign_key "garments", "users"
  add_foreign_key "outfit_garments", "garments"
  add_foreign_key "outfit_garments", "outfits"
  add_foreign_key "outfits", "users"
end
