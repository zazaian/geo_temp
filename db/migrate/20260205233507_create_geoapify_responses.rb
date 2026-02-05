class CreateGeoapifyResponses < ActiveRecord::Migration[8.0]
  def change
    create_table :geoapify_responses do |t|
      t.string :country
      t.string :country_code
      t.string :state
      t.string :county
      t.string :city
      t.string :postcode
      t.string :suburb
      t.string :street
      t.string :housenumber
      t.float :longitude
      t.float :latitude
      t.string :formatted
      t.string :address_line1
      t.string :address_line2
      t.string :category
      t.string :timezone_name
      t.string :plus_code
      t.string :plus_code_short
      t.integer :confidence
      t.string :match_type
      t.string :query_text

      t.timestamps
    end
  end
end
