class HomeBlock < ApplicationRecord
  validates :clave, presence: true, uniqueness: true

  scope :ordenados, -> { order(:orden) }

  def seleccion = super || []

  # Devuelve el bloque por clave, o uno vacío en memoria para que las vistas
  # de la home nunca revienten si todavía no se corrió el seed.
  def self.[](clave)
    find_by(clave: clave) || new(clave: clave)
  end

  def trips_seleccionados
    return Trip.none if seleccion.blank?

    Trip.publicados.where(id: seleccion).in_order_of(:id, seleccion)
  end
end
