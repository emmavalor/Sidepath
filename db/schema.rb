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

ActiveRecord::Schema[8.1].define(version: 2026_12_08_115803) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "postgis"

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "icon"
  end

  create_table "category_points", force: :cascade do |t|
    t.bigint "point_id", null: false
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_category_points_on_category_id"
    t.index ["point_id"], name: "index_category_points_on_point_id"
  end

  create_table "collection_secrets", force: :cascade do |t|
    t.bigint "point_id", null: false
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["point_id"], name: "index_collection_secrets_on_point_id"
    t.index ["user_id"], name: "index_collection_secrets_on_user_id"
  end

  create_table "path_points", force: :cascade do |t|
    t.bigint "point_id", null: false
    t.bigint "path_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["path_id"], name: "index_path_points_on_path_id"
    t.index ["point_id"], name: "index_path_points_on_point_id"
  end

  create_table "paths", force: :cascade do |t|
    t.string "start_address"
    t.string "end_address"
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.float "end_latitude"
    t.float "end_longitude"
    t.float "start_latitude"
    t.float "start_longitude"
    t.integer "associated_path"
    t.string "kind"
    t.index ["user_id"], name: "index_paths_on_user_id"
  end

  create_table "points", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "image_url"
    t.float "latitude"
    t.float "longitude"
    t.string "address"
    t.string "kind"
    t.float "rating"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin_recommendation", default: false, null: false
    t.geography "lonlat", limit: {:srid=>4326, :type=>"st_point", :geographic=>true}
    t.index ["lonlat"], name: "index_points_on_lonlat", using: :gist
  end

  create_table "segments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "point_a_id", null: false
    t.bigint "point_b_id", null: false
    t.index ["point_a_id"], name: "index_segments_on_point_a_id", unique: true
    t.index ["point_b_id"], name: "index_segments_on_point_b_id", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "category_points", "categories"
  add_foreign_key "category_points", "points"
  add_foreign_key "collection_secrets", "points"
  add_foreign_key "collection_secrets", "users"
  add_foreign_key "path_points", "paths"
  add_foreign_key "path_points", "points"
  add_foreign_key "paths", "users"
  add_foreign_key "segments", "points", column: "point_a_id"
  add_foreign_key "segments", "points", column: "point_b_id"
end
