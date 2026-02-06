class GeoapifyResponse < ApplicationRecord
  def initialize(payload)
    @payload = payload
  end

  def feature
    @feature ||= payload["type"]["features"].first
  end

  def coords
    @coords ||= feature["geometry"]["coordinates"]
  end

  def longitude
    coords[0]
  end

  def latitude
    coords[1]
  end

  def has_bounding_box?
  end
end

# Example Response for Single Residence
#
# {"type" => "FeatureCollection",
#  "features" =>
#   [{"type" => "Feature",
#     "geometry" => {"type" => "Point", "coordinates" => [-83.053862, 42.344964]},
#     "properties" =>
#      {"country_code" => "us",
#       "housenumber" => "2915",
#       "street" => "John R Street",
#       "country" => "United States",
#       "county" => "Wayne County",
#       "datasource" => {"sourcename" => "openaddresses", "attribution" => "© OpenAddresses contributors", "license" => "BSD-3-Clause License"},
#       "postcode" => "48201",
#       "state" => "Michigan",
#       "state_code" => "MI",
#       "county_code" => "WY",
#       "district" => "Detroit",
#       "city" => "Detroit",
#       "lon" => -83.053862,
#       "lat" => 42.344964,
#       "result_type" => "building",
#       "formatted" => "2915 John R Street, Detroit, MI 48201, United States of America",
#       "address_line1" => "2915 John R Street",
#       "address_line2" => "Detroit, MI 48201, United States of America",
#       "timezone" =>
#        {"name" => "America/Detroit",
#         "offset_STD" => "-05:00",
#         "offset_STD_seconds" => -18000,
#         "offset_DST" => "-04:00",
#         "offset_DST_seconds" => -14400,
#         "abbreviation_STD" => "EST",
#         "abbreviation_DST" => "EDT"},
#       "plus_code" => "86JR8WVW+XF",
#       "plus_code_short" => "VW+XF Detroit, Wayne County, United States",
#       "iso3166_2" => "US-MI",
#       "rank" =>
#        {"popularity" => 5.924256339311099,
#         "confidence" => 1,
#         "confidence_city_level" => 1,
#         "confidence_street_level" => 1,
#         "confidence_building_level" => 1,
#         "match_type" => "full_match"},
#       "place_id" =>
#        "51d11f9a7972c354c0590f26c5c7272c4540c00203e2034b6f70656e6164647265737365733a616464726573733a75732f6d692f636974795f6f665f646574726f69742d6164647265737365732d636974793a33323766613361303265393764376362"}}],
#  "query" =>
#   {"text" => "2915 John R St Apt 705, Detroit, MI 48201",
#    "parsed" =>
#     {"unit" => "apt 705",
#      "housenumber" => "2915",
#      "street" => "john st",
#      "postcode" => "48201",
#      "city" => "detroit",
#      "state" => "mi",
#      "expected_type" => "building"}}}

# Example response for place of interest (with bounding box)
# {"type" => "FeatureCollection",
#  "features" =>
#   [{"type" => "Feature",
#     "properties" =>
#      {"datasource" =>
#        {"sourcename" => "openstreetmap",
#         "attribution" => "© OpenStreetMap contributors",
#         "license" => "Open Database License",
#         "url" => "https://www.openstreetmap.org/copyright"},
#       "country" => "United States",
#       "country_code" => "us",
#       "state" => "Michigan",
#       "county" => "Wayne County",
#       "city" => "Detroit",
#       "postcode" => "48207",
#       "street" => "Inselruhe Avenue",
#       "housenumber" => "3",
#       "iso3166_2" => "US-MI",
#       "lon" => -82.9850483,
#       "lat" => 42.3364179,
#       "state_code" => "MI",
#       "result_type" => "building",
#       "formatted" => "3 Inselruhe Avenue, Detroit, MI 48207, United States of America",
#       "address_line1" => "3 Inselruhe Avenue",
#       "address_line2" => "Detroit, MI 48207, United States of America",
#       "timezone" =>
#        {"name" => "America/Detroit",
#         "offset_STD" => "-05:00",
#         "offset_STD_seconds" => -18000,
#         "offset_DST" => "-04:00",
#         "offset_DST_seconds" => -14400,
#         "abbreviation_STD" => "EST",
#         "abbreviation_DST" => "EDT"},
#       "plus_code" => "86JV82P7+HX",
#       "plus_code_short" => "82P7+HX Detroit, Wayne County, United States",
#       "rank" =>
#        {"importance" => 9.99999999995449e-06,
#         "popularity" => 4.772376628955283,
#         "confidence" => 1,
#         "confidence_city_level" => 1,
#         "confidence_street_level" => 1,
#         "confidence_building_level" => 1,
#         "match_type" => "full_match"},
#       "place_id" => "51bf5e06080bbf54c059fe24e3bd0f2b4540f00103f9013468a27001000000c00203"},
#     "geometry" => {"type" => "Point", "coordinates" => [-82.9850483, 42.3364179]},
#     "bbox" => [-82.9850983, 42.3363679, -82.9849983, 42.3364679]},
#    {"type" => "Feature",
#     "properties" =>
#      {"datasource" =>
#        {"sourcename" => "openstreetmap",
#         "attribution" => "© OpenStreetMap contributors",
#         "license" => "Open Database License",
#         "url" => "https://www.openstreetmap.org/copyright"},
#       "name" => "Belle Isle Aquarium",
#       "country" => "United States",
#       "country_code" => "us",
#       "state" => "Michigan",
#       "county" => "Wayne County",
#       "city" => "Detroit",
#       "postcode" => "48207",
#       "street" => "Inselruhe Avenue",
#       "housenumber" => "3",
#       "iso3166_2" => "US-MI",
#       "lon" => -82.98517861739904,
#       "lat" => 42.3363027,
#       "state_code" => "MI",
#       "result_type" => "amenity",
#       "formatted" => "Belle Isle Aquarium, 3 Inselruhe Avenue, Detroit, MI 48207, United States of America",
#       "address_line1" => "Belle Isle Aquarium",
#       "address_line2" => "3 Inselruhe Avenue, Detroit, MI 48207, United States of America",
#       "category" => "entertainment.aquarium",
#       "timezone" =>
#        {"name" => "America/Detroit",
#         "offset_STD" => "-05:00",
#         "offset_STD_seconds" => -18000,
#         "offset_DST" => "-04:00",
#         "offset_DST_seconds" => -14400,
#         "abbreviation_STD" => "EST",
#         "abbreviation_DST" => "EDT"},
#       "plus_code" => "86JV82P7+GW",
#       "plus_code_short" => "82P7+GW Detroit, Wayne County, United States",
#       "rank" =>
#        {"importance" => 0.21490054107343942,
#         "popularity" => 4.772376628955283,
#         "confidence" => 1,
#         "confidence_city_level" => 1,
#         "confidence_street_level" => 1,
#         "confidence_building_level" => 1,
#         "match_type" => "inner_part"},
#       "place_id" => "51a29c9d2a0dbf54c0593b0785f70b2b4540f00102f9015e2a640600000000c0020192031342656c6c652049736c6520417175617269756d"},
#     "geometry" => {"type" => "Point", "coordinates" => [-82.98517861739904, 42.3363027]},
#     "bbox" => [-82.9854138, 42.3359526, -82.9849207, 42.3366592]}],
#  "query" =>
#   {"text" => "3 Inselruhe Ave, Detroit, MI 48207",
#    "parsed" => {"housenumber" => "3", "street" => "inselruhe ave", "postcode" => "48207", "city" => "detroit", "state" => "mi", "expected_type" => "building"}}}
