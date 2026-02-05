class CreateOpenWeatherResponses < ActiveRecord::Migration[8.0]
  def change
    create_table :open_weather_responses do |t|
      t.float :longitude
      t.float :latitude
      t.string :weather_main
      t.string :weather_description
      t.float :temperature
      t.float :feels_like
      t.float :temp_min
      t.float :temp_max
      t.integer :pressure
      t.integer :humidity
      t.integer :sea_level
      t.integer :ground_level
      t.integer :visibility
      t.float :wind_speed
      t.integer :wind_degrees
      t.float :wind_gust
      t.string :country
      t.integer :sunrise
      t.integer :sunset
      t.integer :timezone

      t.timestamps
    end
  end
end
