# frozen_string_literal: true

module Ui
  # Boton/enlace con las variantes del diseno: primary, wa, ghost y outline.
  class ButtonComponent < ApplicationComponent
    VARIANTS = {
      primary: "btn btn-primary",
      wa: "btn btn-wa",
      ghost: "btn btn-ghost",
      outline: "btn btn-outline"
    }.freeze

    SIZES = {
      sm: "px-5 py-2.5 text-[14px]",
      md: "px-5 py-2.5 text-[15px]",
      lg: "px-7 py-4 text-[16px]",
      xl: "px-8 py-4 text-[16px]"
    }.freeze

    def initialize(label:, href: nil, variant: :primary, size: :md, icon: nil, icon_position: :left,
                   icon_size: 18, external: false, classes: nil, **html_options)
      @label = label
      @href = href
      @variant = variant.to_sym
      @size = size.to_sym
      @icon = icon
      @icon_position = icon_position.to_sym
      @icon_size = icon_size
      @external = external
      @classes = classes
      @html_options = html_options
    end

    private

    attr_reader :label, :href, :icon, :icon_size

    def css_classes
      [
        "inline-flex items-center justify-center gap-2 rounded-full",
        VARIANTS.fetch(@variant),
        SIZES.fetch(@size),
        @classes
      ].compact.join(" ")
    end

    def icon_left? = icon.present? && @icon_position == :left
    def icon_right? = icon.present? && @icon_position == :right

    def link_options
      opts = @html_options.merge(class: css_classes)
      opts.merge!(target: "_blank", rel: "noopener") if @external
      opts
    end
  end
end
