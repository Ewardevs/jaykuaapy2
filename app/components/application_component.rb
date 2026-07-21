# frozen_string_literal: true

class ApplicationComponent < ViewComponent::Base
  FALLBACK_WHATSAPP = "595981234567"

  # Datos de contacto administrables desde el panel. Se cachea por request
  # para no consultar la misma fila una vez por componente.
  def settings
    @settings ||= SiteSetting.current
  end

  def whatsapp_number
    settings.whatsapp_digits.presence || FALLBACK_WHATSAPP
  end

  def whatsapp_url(message)
    "https://wa.me/#{whatsapp_number}?text=#{ERB::Util.url_encode(message)}"
  end
end
