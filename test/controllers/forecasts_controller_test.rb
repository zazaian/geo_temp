require "test_helper"

class ForecastsControllerTest < ActionDispatch::IntegrationTest
  test "GET /forecasts/new renders successfully" do
    get new_forecast_url
    assert_response :success
  end

  test "POST /forecasts/fetch builds geocoder and forecaster and assigns @forecaster" do
    zip_code = "90210"

    # Stub Geocoder instance
    geocoder = Minitest::Mock.new
    geocoder.expect :geocode, true
    geocoder.expect :latitude, 34.0901
    geocoder.expect :longitude, -118.4065

    # Stub Forecaster instance
    forecaster = Minitest::Mock.new
    forecaster.expect :forecast, true

    # Stub constructors
    Geocoder.stub :new, geocoder do
      Forecaster.stub :new, forecaster do
        post fetch_forecasts_url, params: { zip_code: zip_code }

        assert_response :success
        assert_not_nil assigns(:forecaster)
      end
    end

    geocoder.verify
    forecaster.verify
  end
end
