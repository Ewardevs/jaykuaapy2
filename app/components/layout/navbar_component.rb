# frozen_string_literal: true

module Layout
  class NavbarComponent < ApplicationComponent
    LINKS = [
      { label: "Inicio",   href: "#inicio" },
      { label: "Destinos", href: "#destinos" },
      { label: "Paquetes", href: "#paquetes" },
      { label: "Nosotros", href: "#nosotros" },
      { label: "Contacto", href: "#contacto" }
    ].freeze

    private

    def booking_url = whatsapp_url("Hola Jaikuaapy, quiero reservar un viaje")
  end
end
