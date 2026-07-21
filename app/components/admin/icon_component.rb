# frozen_string_literal: true

module Admin
  # Iconos del panel. Mismo criterio que Ui::IconComponent en el sitio público:
  # los SVG viven una sola vez, indexados por nombre.
  class IconComponent < ViewComponent::Base
    ICONS = {
      dashboard: %(<path d="M4 4h7v7H4V4Zm9 0h7v4h-7V4Zm0 7h7v9h-7v-9ZM4 14h7v6H4v-6Z" stroke-linejoin="round"/>),
      trips: %(<path d="M3 12h18M6 12l3-7h6l3 7M5 12l1.5 7h11L19 12M9 19v2m6-2v2" stroke-linecap="round" stroke-linejoin="round"/>),
      pin: %(<path d="M12 21s7-5.5 7-11a7 7 0 1 0-14 0c0 5.5 7 11 7 11Z" stroke-linejoin="round"/><circle cx="12" cy="10" r="2.5"/>),
      home: %(<path d="M4 10.5 12 4l8 6.5V19a1 1 0 0 1-1 1h-4v-6H9v6H5a1 1 0 0 1-1-1v-8.5Z" stroke-linejoin="round"/>),
      media: %(<rect x="4" y="5.5" width="16" height="13" rx="1.5"/><path d="M4 15l4.5-4.5 3 3L16 9l4 4" stroke-linejoin="round"/>),
      settings: %(<circle cx="12" cy="12" r="3.5"/><path d="M4.5 12a7.5 7.5 0 0 1 .3-2.1l-2-1.5 1.5-2.6 2.3.9c.6-.5 1.3-.9 2-1.2l.3-2.4h3l.3 2.4c.7.3 1.4.7 2 1.2l2.3-.9 1.5 2.6-2 1.5c.1.4.2.9.2 1.3s-.1.9-.2 1.3l2 1.5-1.5 2.6-2.3-.9c-.6.5-1.3.9-2 1.2l-.3 2.4h-3l-.3-2.4c-.7-.3-1.4-.7-2-1.2l-2.3.9-1.5-2.6 2-1.5c-.2-.4-.3-.9-.3-1.4Z" stroke-linejoin="round"/>),
      plus: %(<path d="M12 5v14m-7-7h14" stroke-linecap="round"/>),
      check: %(<path d="m5 12 4.5 4.5L19 7" stroke-linecap="round" stroke-linejoin="round"/>),
      clock: %(<circle cx="12" cy="12" r="9"/><path d="M12 8v5l3 2" stroke-linecap="round"/>),
      lines: %(<path d="M4 12h16M4 6h16M4 18h10" stroke-linecap="round"/>),
      chat: %(<path d="M21 11.5a8.4 8.4 0 0 1-9 8.4A8.6 8.6 0 0 1 4 18l-1 3 3-1a8.4 8.4 0 0 1-1-4.5A8.4 8.4 0 0 1 21 11.5Z" stroke-linejoin="round"/>),
      search: %(<circle cx="11" cy="11" r="7"/><path d="m21 21-3.5-3.5" stroke-linecap="round"/>),
      bell: %(<path d="M6 9a6 6 0 1 1 12 0c0 4 1.5 5.5 1.5 5.5H4.5S6 13 6 9Z" stroke-linejoin="round"/><path d="M10 18a2 2 0 0 0 4 0" stroke-linecap="round"/>),
      chevron_down: %(<path d="m6 9 6 6 6-6" stroke-linecap="round" stroke-linejoin="round"/>),
      chevron_left: %(<path d="M15 6l-6 6 6 6" stroke-linecap="round" stroke-linejoin="round"/>),
      chevron_right: %(<path d="m9 6 6 6-6 6" stroke-linecap="round" stroke-linejoin="round"/>),
      close: %(<path d="M6 6l12 12M18 6 6 18" stroke-linecap="round"/>),
      edit: %(<path d="M12 20h9M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5Z" stroke-linejoin="round"/>),
      trash: %(<path d="M4 7h16M9 7V4h6v3m-8 0 1 13h8l1-13" stroke-linecap="round" stroke-linejoin="round"/>),
      copy: %(<rect x="9" y="9" width="11" height="11" rx="2"/><path d="M5 15V6a1 1 0 0 1 1-1h9" stroke-linecap="round"/>),
      drag: %(<path d="M8 6h8M8 12h8M8 18h8" stroke-linecap="round"/>),
      upload: %(<path d="M12 16V4m0 0 4 4m-4-4-4 4" stroke-linecap="round" stroke-linejoin="round"/><path d="M4 16v3a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-3" stroke-linecap="round"/>),
      calendar: %(<rect x="4" y="5" width="16" height="15" rx="2"/><path d="M4 10h16M9 3v4m6-4v4" stroke-linecap="round"/>),
      star_outline: %(<path d="M12 2l2.9 6.3 6.9.7-5.1 4.7 1.4 6.8L12 17.8 5.9 20.5l1.4-6.8L2.2 9l6.9-.7L12 2Z" stroke-linejoin="round"/>),
      logo: %(<path d="M3 11.5 21 4l-7.5 17.5-2.4-7.1L3 11.5Z" fill="currentColor" stroke="none"/>)
    }.freeze

    STAR_FILLED = %(<path d="M12 2l2.9 6.3 6.9.7-5.1 4.7 1.4 6.8L12 17.8 5.9 20.5l1.4-6.8L2.2 9l6.9-.7L12 2Z"/>)

    def initialize(name:, size: 18, stroke_width: 1.7, **html_options)
      @name = name.to_sym
      @size = size
      @stroke_width = stroke_width
      @html_options = html_options
    end

    def call
      return star_filled if @name == :star

      paths = ICONS.fetch(@name) { raise ArgumentError, "Icono admin desconocido: #{@name}" }

      tag.svg(paths.html_safe,
              width: @size, height: @size, viewBox: "0 0 24 24", fill: "none",
              stroke: "currentColor", "stroke-width": @stroke_width, "aria-hidden": "true",
              **@html_options)
    end

    private

    def star_filled
      tag.svg(STAR_FILLED.html_safe, width: @size, height: @size, viewBox: "0 0 24 24",
              fill: "currentColor", "aria-hidden": "true", **@html_options)
    end
  end
end
