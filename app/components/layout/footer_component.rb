# frozen_string_literal: true

module Layout
  class FooterComponent < ApplicationComponent
    QUICK_LINKS = [
      { label: "Inicio",   href: "#inicio" },
      { label: "Paquetes", href: "#paquetes" },
      { label: "Nosotros", href: "#nosotros" },
      { label: "Contacto", href: "#contacto" }
    ].freeze

    private

    def destinos = Category.ordenadas.limit(5)

    def socials
      [
        { icon: :whatsapp,  label: "WhatsApp",  href: "https://wa.me/#{whatsapp_number}" },
        { icon: :instagram, label: "Instagram", href: instagram_url },
        { icon: :facebook,  label: "Facebook",  href: facebook_url }
      ].select { |s| s[:href].present? }
    end

    def instagram_url
      handle = settings.instagram.to_s.strip
      return nil if handle.blank?

      handle.start_with?("http") ? handle : "https://instagram.com/#{handle.delete_prefix('@')}"
    end

    def facebook_url
      value = settings.facebook.to_s.strip
      return nil if value.blank?

      value.start_with?("http") ? value : "https://#{value}"
    end

    def contact_lines
      [ settings.telefono, settings.whatsapp, settings.email ].compact_blank.uniq
    end
  end
end
