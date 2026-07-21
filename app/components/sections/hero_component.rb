# frozen_string_literal: true

module Sections
  class HeroComponent < ApplicationComponent
    AVATARS = [
      "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=80&q=80&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=80&q=80&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=80&q=80&auto=format&fit=crop"
    ].freeze

    FALLBACK_IMAGE = "https://images.unsplash.com/photo-1472396961693-142e6e269027?w=2000&q=80&auto=format&fit=crop"

    def initialize(block:)
      @block = block
    end

    private

    attr_reader :block

    def titulo = block.titulo.presence || "Conocé Paraguay y el mundo con nosotros"
    def subtitulo = block.subtitulo.presence
    def boton = block.boton.presence || "Explorar destinos"
    def imagen = block.imagen.presence || FALLBACK_IMAGE

    def quote_url = whatsapp_url("Hola Jaikuaapy, quiero solicitar un presupuesto")
  end
end
