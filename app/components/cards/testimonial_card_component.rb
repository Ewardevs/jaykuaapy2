# frozen_string_literal: true

module Cards
  class TestimonialCardComponent < ApplicationComponent
    def initialize(quote:, author:, trip:, avatar:, rating: 5, delay: nil)
      @quote = quote
      @author = author
      @trip = trip
      @avatar = avatar
      @rating = rating
      @delay = delay
    end

    private

    attr_reader :quote, :author, :trip, :avatar, :rating, :delay
  end
end
