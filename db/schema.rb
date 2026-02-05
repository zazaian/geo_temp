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

ActiveRecord::Schema[8.1].define(version: 2026_02_05_235538) do
  create_table "geoapify_responses", force: :cascade do |t|
    t.string "address_line1"
    t.string "address_line2"
    t.string "category"
    t.string "city"
    t.integer "confidence"
    t.string "country"
    t.string "country_code"
    t.string "county"
    t.datetime "created_at", null: false
    t.string "formatted"
    t.string "housenumber"
    t.float "latitude"
    t.float "longitude"
    t.string "match_type"
    t.string "plus_code"
    t.string "plus_code_short"
    t.string "postcode"
    t.string "query_text"
    t.string "state"
    t.string "street"
    t.string "suburb"
    t.string "timezone_name"
    t.datetime "updated_at", null: false
  end

  create_table "open_weather_responses", force: :cascade do |t|
    t.string "country"
    t.datetime "created_at", null: false
    t.float "feels_like"
    t.integer "ground_level"
    t.integer "humidity"
    t.float "latitude"
    t.float "longitude"
    t.integer "pressure"
    t.integer "sea_level"
    t.integer "sunrise"
    t.integer "sunset"
    t.float "temp_max"
    t.float "temp_min"
    t.float "temperature"
    t.integer "timezone"
    t.datetime "updated_at", null: false
    t.integer "visibility"
    t.string "weather_description"
    t.string "weather_main"
    t.integer "wind_degrees"
    t.float "wind_gust"
    t.float "wind_speed"
  end
end
