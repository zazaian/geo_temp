class ForecastsController < ApplicationController
  def new
  end

  def fetch
    # Build a geocoder and pass in the address
    geocoder = Geocoder.new(address: params[:zip])
    geocoder.geocode


    @results = "stuff"
  end
end
