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

ActiveRecord::Schema[8.1].define(version: 2026_12_03_140045) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "postgis"

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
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
    t.index ["user_id"], name: "index_paths_on_user_id"
  end

# Could not dump table "points" because of following StandardError
#   Unknown type 'geography' for column 'lonlat'


  create_table "spatial_ref_sys", primary_key: "srid", id: :integer, default: nil, force: :cascade do |t|
    t.string "auth_name", limit: 256
    t.integer "auth_srid"
    t.string "srtext", limit: 2048
    t.string "proj4text", limit: 2048
    t.check_constraint "srid > 0 AND srid <= 998999", name: "spatial_ref_sys_srid_check"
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
end
