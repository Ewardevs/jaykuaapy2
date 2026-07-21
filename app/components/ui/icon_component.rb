# frozen_string_literal: true

module Ui
  # Los SVG del diseno vienen inline y se repiten decenas de veces.
  # Aca viven una sola vez, indexados por nombre.
  class IconComponent < ApplicationComponent
    # :fill  -> el path se pinta con fill="currentColor"
    # :stroke -> el path se traza con stroke="currentColor"
    ICONS = {
      whatsapp: [ :fill, %(<path d="M12 2a10 10 0 0 0-8.6 15l-1.3 4.8 4.9-1.3A10 10 0 1 0 12 2Zm5.8 14.2c-.2.7-1.4 1.3-2 1.4-.5 0-1.2.1-1.9-.1-.4-.2-1-.3-1.8-.6-3.1-1.3-5-4.4-5.2-4.6-.1-.2-1.2-1.6-1.2-3s.7-2.1 1-2.4c.2-.3.5-.4.7-.4h.5c.2 0 .4 0 .6.5l.8 2c.1.1.1.3 0 .5l-.4.5-.3.4c-.2.1-.3.3-.1.6.1.3.7 1.1 1.4 1.8.9.8 1.7 1 2 1.2.3.1.4.1.6-.1l.8-1c.2-.2.4-.2.6-.1l1.9.9c.2.1.4.2.4.3.1.1.1.6-.1 1.3Z"/>) ],
      star: [ :fill, %(<path d="M12 2l2.9 6.3 6.9.7-5.1 4.7 1.4 6.8L12 17.8 5.9 20.5l1.4-6.8L2.2 9l6.9-.7L12 2Z"/>) ],
      facebook: [ :fill, %(<path d="M13.5 21v-7h2.4l.4-2.8h-2.8V9.4c0-.8.2-1.4 1.4-1.4h1.5V5.5c-.3 0-1.2-.1-2.2-.1-2.2 0-3.7 1.3-3.7 3.8v2H8.2V14h2.3v7h3Z"/>) ],
      arrow_right: [ :stroke, %(<path d="M5 12h14m-6-6 6 6-6 6" stroke-linecap="round" stroke-linejoin="round"/>) ],
      arrow_down: [ :stroke, %(<path d="M12 5v14m-6-6 6 6 6-6" stroke-linecap="round" stroke-linejoin="round"/>) ],
      arrow_up: [ :stroke, %(<path d="M12 19V5m-6 6 6-6 6 6" stroke-linecap="round" stroke-linejoin="round"/>) ],
      check: [ :stroke, %(<path d="m5 12 4.5 4.5L19 7" stroke-linecap="round" stroke-linejoin="round"/>) ],
      menu: [ :stroke, %(<path d="M4 7h16M4 12h16M4 17h16" stroke-linecap="round"/>) ],
      close: [ :stroke, %(<path d="M6 6l12 12M18 6 6 18" stroke-linecap="round"/>) ],
      bus: [ :stroke, %(<path d="M3 16V7a2 2 0 0 1 2-2h11a2 2 0 0 1 2 2v9m-15 0h15m-15 0a2 2 0 0 0 2 2 2 2 0 0 0 2-2m11 0a2 2 0 0 0 2-2v-3l-3-3m1 8a2 2 0 0 1-2 2 2 2 0 0 1-2-2" stroke-linecap="round" stroke-linejoin="round"/>) ],
      info: [ :stroke, %(<circle cx="12" cy="12" r="9"/><path d="M12 11v5m0-8.5h.01" stroke-linecap="round"/>) ],
      shield: [ :stroke, %(<path d="M12 3 5 6v5c0 4.3 2.9 8.3 7 9.6 4.1-1.3 7-5.3 7-9.6V6l-7-3Z" stroke-linejoin="round"/><path d="m9 12 2 2 4-4" stroke-linecap="round" stroke-linejoin="round"/>) ],
      pin: [ :stroke, %(<path d="M12 21s7-5.5 7-11a7 7 0 1 0-14 0c0 5.5 7 11 7 11Z" stroke-linejoin="round"/><circle cx="12" cy="10" r="2.5"/>) ],
      clock: [ :stroke, %(<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2" stroke-linecap="round"/>) ],
      heart: [ :stroke, %(<path d="M20.8 8.6a4.6 4.6 0 0 0-7.5-1.4L12 8.4l-1.3-1.2A4.6 4.6 0 1 0 4.2 13l7 6.5a1.2 1.2 0 0 0 1.6 0l7-6.5a4.6 4.6 0 0 0 1-4.4Z" stroke-linejoin="round"/>) ],
      tag: [ :stroke, %(<path d="M3.5 12.4 11 4.9a2 2 0 0 1 1.4-.6h5.1a2 2 0 0 1 2 2v5.1a2 2 0 0 1-.6 1.4l-7.5 7.5a2 2 0 0 1-2.8 0l-4.6-4.6a2 2 0 0 1 0-2.8Z" stroke-linejoin="round"/><circle cx="15.5" cy="8.5" r="1.4" fill="currentColor" stroke="none"/>) ],
      headset: [ :stroke, %(<path d="M4 13v-1a8 8 0 0 1 16 0v1" stroke-linecap="round"/><rect x="3" y="13" width="4" height="6" rx="1.6"/><rect x="17" y="13" width="4" height="6" rx="1.6"/><path d="M20 19a3 3 0 0 1-3 3h-3" stroke-linecap="round"/>) ],
      mail: [ :stroke, %(<rect x="3" y="5" width="18" height="14" rx="2.5"/><path d="m4 7 8 6 8-6" stroke-linecap="round" stroke-linejoin="round"/>) ],
      instagram: [ :stroke, %(<rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1.2" fill="currentColor" stroke="none"/>) ]
    }.freeze

    def initialize(name:, size: 20, stroke_width: 1.8, **html_options)
      @name = name.to_sym
      @size = size
      @stroke_width = stroke_width
      @html_options = html_options
      raise ArgumentError, "Icono desconocido: #{name}" unless ICONS.key?(@name)
    end

    def call
      mode, paths = ICONS.fetch(@name)

      attrs = {
        width: @size,
        height: @size,
        viewBox: "0 0 24 24",
        fill: mode == :fill ? "currentColor" : "none",
        "aria-hidden": "true"
      }
      attrs.merge!(stroke: "currentColor", "stroke-width": @stroke_width) if mode == :stroke
      attrs.merge!(@html_options)

      tag.svg(paths.html_safe, **attrs)
    end
  end
end
