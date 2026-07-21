# frozen_string_literal: true

module Ui
  # Pildoras que van encima de las imagenes (pais, fecha, "Mas vendido").
  class BadgeComponent < ApplicationComponent
    VARIANTS = {
      light: "bg-white/92 text-forest",
      solid_light: "bg-white/95 text-forest",
      forest: "bg-forest text-white",
      leaf: "bg-leaf text-white shadow-soft"
    }.freeze

    def initialize(label:, variant: :light, classes: nil)
      @label = label
      @variant = variant.to_sym
      @classes = classes
    end

    def call
      tag.span(@label, class: [ "px-3 py-1 rounded-full text-[12px] font-bold", VARIANTS.fetch(@variant), @classes ].compact.join(" "))
    end
  end
end
