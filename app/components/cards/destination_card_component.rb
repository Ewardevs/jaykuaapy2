# frozen_string_literal: true

module Cards
  class DestinationCardComponent < ApplicationComponent
    def initialize(name:, country:, description:, image:, image_alt:, delay: nil)
      @name = name
      @country = country
      @description = description
      @image = image
      @image_alt = image_alt
      @delay = delay
    end

    private

    attr_reader :name, :country, :description, :image, :image_alt, :delay

    def href = whatsapp_url("Hola Jaikuaapy, me interesa #{name}")

    def scrim_style
      "background:linear-gradient(180deg,rgba(8,28,15,0) 35%,rgba(8,28,15,.82) 100%)"
    end
  end
end
