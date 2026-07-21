class PagesController < ApplicationController
  def home
    @hero = HomeBlock["hero"]
    @about = HomeBlock["nosotros"]
    @benefits = HomeBlock["beneficios"]
    @featured = HomeBlock["destacados"]
    @categories = Category.ordenadas
    @trips = @featured.trips_seleccionados.presence || Trip.destacados.limit(3)
    @inquiry = Inquiry.new
  end
end
