# frozen_string_literal: true

module Cards
  class PackageCardComponent < ApplicationComponent
    def initialize(trip:, featured: false, delay: nil)
      @trip = trip
      @featured = featured
      @delay = delay
    end

    private

    attr_reader :trip, :delay

    def featured? = @featured

    def href = whatsapp_url("Hola Jaikuaapy, quiero reservar #{trip.titulo}")

    def precio
      trip.desde ? "Desde #{trip.precio_formateado}" : trip.precio_formateado
    end

    def proxima_salida
      fecha = trip.fechas.map { |f| Date.parse(f) rescue nil }.compact.select { |d| d >= Date.current }.min
      fecha && I18n.l(fecha, format: :short)
    end

    def card_classes
      base = "reveal lift group bg-white rad overflow-hidden flex flex-col"
      if featured?
        "#{base} shadow-lift border-2 border-accent-soft relative"
      else
        "#{base} shadow-card border border-emerald-100/70"
      end
    end
  end
end
