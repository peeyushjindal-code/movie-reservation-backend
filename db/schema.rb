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

ActiveRecord::Schema[8.0].define(version: 2025_10_24_060401) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "languages", force: :cascade do |t|
    t.string "language"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "movie_languages", force: :cascade do |t|
    t.bigint "movie_id", null: false
    t.bigint "language_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["language_id"], name: "index_movie_languages_on_language_id"
    t.index ["movie_id"], name: "index_movie_languages_on_movie_id"
  end

  create_table "movies", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.string "poster"
    t.string "language", default: [], array: true
    t.date "release_date"
    t.string "genre", default: [], array: true
    t.string "tags", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ratings", force: :cascade do |t|
    t.bigint "movie_id", null: false
    t.bigint "user_id", null: false
    t.float "score"
    t.text "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["movie_id"], name: "index_ratings_on_movie_id"
    t.index ["user_id"], name: "index_ratings_on_user_id"
  end

  create_table "reservations", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.float "total_cost", null: false
    t.float "discount", default: 0.0
    t.float "tax", default: 0.0
    t.boolean "is_canceled", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_reservations_on_user_id"
    t.check_constraint "discount >= 0::double precision", name: "check_discount_non_negative"
    t.check_constraint "tax >= 0::double precision", name: "check_tax_non_negative"
    t.check_constraint "total_cost >= 0::double precision", name: "check_total_cost_non_negative"
  end

  create_table "screen_rows", force: :cascade do |t|
    t.bigint "theater_screen_id", null: false
    t.string "row_name"
    t.integer "no_of_seats"
    t.string "row_type"
    t.integer "arrange_patterns", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["theater_screen_id"], name: "index_screen_rows_on_theater_screen_id"
  end

  create_table "show_seats", force: :cascade do |t|
    t.bigint "show_time_id", null: false
    t.bigint "screen_row_id", null: false
    t.integer "seat_number"
    t.boolean "is_available"
    t.float "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "reservation_id"
    t.boolean "is_selected", default: false, null: false
    t.datetime "select_at"
    t.bigint "selected_by_id"
    t.index ["reservation_id"], name: "index_show_seats_on_reservation_id"
    t.index ["screen_row_id"], name: "index_show_seats_on_screen_row_id"
    t.index ["selected_by_id"], name: "index_show_seats_on_selected_by_id"
    t.index ["show_time_id"], name: "index_show_seats_on_show_time_id"
  end

  create_table "show_times", force: :cascade do |t|
    t.bigint "theater_screen_id", null: false
    t.date "show_date"
    t.time "show_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "movie_language_id"
    t.index ["movie_language_id"], name: "index_show_times_on_movie_language_id"
    t.index ["theater_screen_id"], name: "index_show_times_on_theater_screen_id"
  end

  create_table "theater_screens", force: :cascade do |t|
    t.bigint "theater_id", null: false
    t.string "title"
    t.integer "screen_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["theater_id"], name: "index_theater_screens_on_theater_id"
  end

  create_table "theaters", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.string "poster"
    t.string "location"
    t.float "lat"
    t.float "long"
    t.string "map_url"
    t.string "state"
    t.string "city"
    t.string "country"
    t.string "address"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["city"], name: "index_theaters_on_city"
    t.index ["country"], name: "index_theaters_on_country"
    t.index ["lat", "long"], name: "index_theaters_on_lat_and_long"
    t.index ["state"], name: "index_theaters_on_state"
  end

  create_table "transactions", force: :cascade do |t|
    t.bigint "reservation_id", null: false
    t.float "amount"
    t.boolean "is_refunded"
    t.jsonb "payment_details", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reservation_id"], name: "index_transactions_on_reservation_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email"
    t.string "phone_number"
    t.string "password_digest"
    t.string "otp"
    t.boolean "otp_verified"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "role", default: "user", null: false
  end

  add_foreign_key "movie_languages", "languages"
  add_foreign_key "movie_languages", "movies"
  add_foreign_key "ratings", "movies"
  add_foreign_key "ratings", "users"
  add_foreign_key "reservations", "users"
  add_foreign_key "screen_rows", "theater_screens"
  add_foreign_key "show_seats", "reservations"
  add_foreign_key "show_seats", "screen_rows"
  add_foreign_key "show_seats", "show_times"
  add_foreign_key "show_seats", "users", column: "selected_by_id"
  add_foreign_key "show_times", "movie_languages"
  add_foreign_key "show_times", "theater_screens"
  add_foreign_key "theater_screens", "theaters"
  add_foreign_key "transactions", "reservations"
end
