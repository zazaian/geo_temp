require "test_helper"

class GeocoderTest < ActiveSupport::TestCase
  setup do
    # address for belle isle aquarium
    geocoder = Geocoder.new(address: "3 Inselruhe Ave, Detroit, MI 48207")

    # if we had more time we would refactor this to stub the Geoapify response
    # in order to speed up testing
    @response = geocoder.geocode
  end

  test "the geoapify response is formatted as expected" do
    # check the response output and formatting
    assert @response["type"] == "FeatureCollection"
  end

  test "gets the correct coords for Belle Isle Aquarium" do
    # get the general properties of the response
    properties = @response["features"].first["properties"]

    # make sure that the latitude and longitude align with reality
    assert properties["lat"] == 42.3364179
    assert properties["lon"] == -82.9850483
  end
end
