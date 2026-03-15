require 'rails_helper'

RSpec.describe TripsQuery do
  let_it_be(:trip_to_paris) { create(:trip, name: "Paris", rating: 5) }
  let_it_be(:trip_to_london) { create(:trip, name: "London", rating: 3) }

  it "filters by search" do
    result = described_class.new(Trip.all, search: "paris").call

    expect(result).to include(trip_to_paris)
    expect(result).not_to include(trip_to_london)
  end

  it "filters by rating" do
    result = described_class.new(Trip.all, min_rating: 4).call

    expect(result).to include(trip_to_paris)
    expect(result).not_to include(trip_to_london)
  end
end
