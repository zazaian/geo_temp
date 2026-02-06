class ForecastsController < ApplicationController
  def new
  end

  def fetch
    # Build a geocoder and pass in the address
    geocoder = Geocoder.new(address: params[:zip_code])
    # Request the coordinates for the given address via the API
    geocoder.geocode

    # Build a forecaster with the correct coordinates
    forecaster = Forecaster.new \
      latitude: geocoder.latitude,
      longitude: geocoder.longitude

    # Request the forecast for the given coordinates
    @results = forecaster.forecast
  end
end
