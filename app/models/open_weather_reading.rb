class OpenWeatherReading

  attr_reader :payload,
    :temperature,
    :feels_like,
    :humidity,
    :conditions,
    :conditions_detail,
    :wind_speed,
    :wind_gust,
    :wind_degrees,
    :visibility,
    :reading_time

  def initialize(payload)
    @payload = payload
  end

  def parse
    # Parse main weather attributes
    @temperature = kelvin_to_f(payload["main"]["temp"])
    @feels_like = kelvin_to_f(payload["main"]["temp"])
    @humidity = payload["main"]["humidity"]

    # Parse detailed weather conditions
    @conditions = payload["weather"].first["main"]
    @conditions_detail = payload["weather"].first["description"]

    # Parse wind conditions
    @wind_speed = payload["wind"]["speed"]
    @wind_gust = payload["wind"]["gust"]
    @wind_degrees = payload["wind"]["deg"]

    # Parse additional weather data
    @visibility = payload["visibility"]
    @reading_at = DateTime.parse(payload["dt_txt"])
  end

  private

  def kelvin_to_f(kelvin_temp)
    1.8*(kelvin_temp - 273) + 32
  end
end

# Example Data Reading
#  {"dt" => 1760745600,
#    "main" =>
#     {"temp" => 290.29,
#      "feels_like" => 289.6,
#      "temp_min" => 289.4,
#      "temp_max" => 290.29,
#      "pressure" => 1013,
#      "sea_level" => 1013,
#      "grnd_level" => 991,
#      "humidity" => 59,
#      "temp_kf" => 0.89},
#    "weather" => [{"id" => 802, "main" => "Clouds", "description" => "scattered clouds", "icon" => "03n"}],
#    "clouds" => {"all" => 33},
#    "wind" => {"speed" => 2.98, "deg" => 159, "gust" => 9.27},
#    "visibility" => 10000,
#    "pop" => 0,
#    "sys" => {"pod" => "n"},
#    "dt_txt" => "2026-02-05 00:00:00"}
