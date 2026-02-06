require "test_helper"

class ForecasterTest < ActiveSupport::TestCase
  setup do
    # address for belle isle aquarium
    forecaster = Forecaster.new(longitude: -82.9850483, latitude: 42.3364179)

    # if we had more time we would refactor this to stub the OpenWeather response
    # in order to speed up testing
    @response = forecaster.forecast
  end

  test "gets a successful response from the OpenWeather API" do
    # make sure we got a successful response from the OpenWeather API
    assert @response["cod"] == "200"
  end

  test "gets a value in kelvin for the current temperature" do
    # make sure that we received a structured weather response, as expected
    forecast = @response["list"].first
    temp_k = forecast["main"]["temp"]
    assert temp_k.is_a?(Float)

    # let's make sure that the temperature in fahrenheit seems sane
    temp_f = Forecaster.k_to_f(temp_k)
    assert -50 < temp_f
    assert temp_f < 150
  end

  test "properly converts kelvin to fahrenheit" do
    fahrenheit = Forecaster.k_to_f(290.29)
    assert fahrenheit == 62.852000000000075
  end
end
