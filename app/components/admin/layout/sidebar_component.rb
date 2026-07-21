# frozen_string_literal: true

module Admin
  module Layout
    class SidebarComponent < ViewComponent::Base
      def initialize(current:)
        @current = current.to_s
      end

      def items
        [
          { id: "dashboard", label: "Dashboard", icon: :dashboard, path: admin_root_path },
          { id: "trips", label: "Viajes", icon: :trips, path: admin_trips_path },
          { id: "categories", label: "Destinos y categorías", icon: :pin, path: admin_categories_path },
          { id: "home", label: "Contenido de la Home", icon: :home, path: admin_home_blocks_path },
          { id: "media", label: "Medios", icon: :media, path: admin_media_path },
          { id: "settings", label: "Contacto y configuración", icon: :settings, path: admin_settings_path }
        ]
      end

      private

      def active?(id) = id == @current

      def item_classes(id)
        base = "w-full flex items-center gap-3 px-3 py-2.5 rounded-xl text-[14px] font-medium transition-colors"
        state = if active?(id)
          "bg-[color-mix(in_srgb,var(--brand-leaf)_16%,white)] text-[var(--brand-forest)]"
        else
          "text-mute hover:bg-slate-50 hover:text-ink"
        end
        "#{base} #{state}"
      end
    end
  end
end
