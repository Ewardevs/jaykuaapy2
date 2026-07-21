# frozen_string_literal: true

module Sections
  class ContactComponent < ApplicationComponent
    def initialize(inquiry:, trips:)
      @inquiry = inquiry
      @trips = trips
    end

    private

    attr_reader :inquiry, :trips

    def details
      [
        { icon: :whatsapp, label: "WhatsApp · Teléfono", value: settings.whatsapp.presence || settings.telefono,
          href: "https://wa.me/#{whatsapp_number}" },
        { icon: :mail, label: "Email", value: settings.email },
        { icon: :pin, label: "Salidas desde", value: settings.direccion }
      ].select { |d| d[:value].present? }
    end
  end
end
