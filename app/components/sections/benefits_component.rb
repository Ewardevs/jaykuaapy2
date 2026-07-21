# frozen_string_literal: true

module Sections
  class BenefitsComponent < ApplicationComponent
    BENEFITS = [
      { icon: :heart, title: "Atención personalizada", delay: 1,
        description: "Un asesor dedicado arma tu viaje según tus gustos, ritmo y presupuesto." },
      { icon: :tag, title: "Mejores precios", delay: 2,
        description: "Tarifas claras en guaraníes, con planes de pago y sin costos ocultos." },
      { icon: :headset, title: "Soporte 24/7", delay: 3,
        description: "Estés donde estés, siempre hay una persona real lista para ayudarte." },
      { icon: :shield, title: "Experiencias verificadas", delay: 4,
        description: "Solo trabajamos con proveedores probados y valorados por viajeros reales." }
    ].freeze

    def initialize(block:, about:)
      @block = block
      @about = about
    end

    private

    attr_reader :block, :about

    def titulo = block.titulo.presence || "Viajar tranquilo, sin sorpresas"
    def lead = block.texto.presence
  end
end
