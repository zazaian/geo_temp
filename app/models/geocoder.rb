class Geocoder
  include HTTParty
  base_uri 'api.geoapify.com'

  attr_reader :response

  # Constantize the API key for geoapify access
  API_KEY = Rails.application.credentials.geoapify_api_key

  # Example Geoapify request
  #
  # https://api.geoapify.com/v1/geocode/search
  # ?text=38%20Upper%20Montagu%20Street%2C%20Westminster%20W1H%201LJ%2C%20United%20Kingdom
  # &apiKey=HEXADECIMAL_API_KEY_HERE

  def initialize(address:)
    @options = { query: { text: address, apiKey: API_KEY } }
  end

  def geocode
    # fetch the response from the API
    @response = self.class.get("/v1/geocode/search", @options)

    # if the response was successful, get the coordinate properties
    if @response["type"] == "FeatureCollection"
      @properties = @response["features"].first["properties"]
    end
  end

  def latitude
    @properties["lat"]
  end

  def longitude
    @properties["lon"]
  end

  def coords
    [longitude, latitude]
  end
end
