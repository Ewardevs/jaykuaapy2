# frozen_string_literal: true

module Sections
  class TestimonialsComponent < ApplicationComponent
    TESTIMONIALS = [
      { author: "Camila Rojas", trip: "Chaco Central", delay: 1,
        quote: "El viaje al Chaco fue impecable. El bus muy cómodo, los guías excelentes y ver los flamencos quedará para siempre en mi memoria.",
        avatar: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=120&q=80&auto=format&fit=crop" },
      { author: "Diego Ferreira", trip: "Foz do Iguaçu", delay: 2,
        quote: "Fuimos a Foz do Iguaçu en familia y todo estuvo organizado al detalle. Precio justo y un trato muy humano de principio a fin.",
        avatar: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=120&q=80&auto=format&fit=crop" },
      { author: "Valentina Méndez", trip: "Cerro Corá · Salto Don Alberto", delay: 3,
        quote: "Reservé por WhatsApp en minutos y me resolvieron todas las dudas. El salto Don Alberto es un paraíso escondido. ¡Volvería sin pensarlo!",
        avatar: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=120&q=80&auto=format&fit=crop" }
    ].freeze
  end
end
