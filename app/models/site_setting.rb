class SiteSetting < ApplicationRecord
  # Fila única con los datos de contacto que consume el sitio público.
  def self.current
    first || create!
  end

  def whatsapp_digits
    whatsapp.to_s.gsub(/\D/, "")
  end
end
