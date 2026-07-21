# frozen_string_literal: true

module Sections
  class CtaComponent < ApplicationComponent
    private

    def booking_url = whatsapp_url("Hola Jaikuaapy, quiero asegurar mi lugar")

    def gradient
      "background:linear-gradient(135deg, var(--brand-forest), color-mix(in srgb, var(--brand-forest) 60%, #0a3a17));"
    end
  end
end
