class Trip < ApplicationRecord
  ESTADOS = %w[borrador publicado].freeze
  MONEDAS = [ "Gs.", "USD" ].freeze

  belongs_to :category, optional: true

  validates :titulo, presence: true
  validates :estado, inclusion: { in: ESTADOS }
  validates :moneda, inclusion: { in: MONEDAS }

  scope :publicados, -> { where(estado: "publicado", activo: true) }
  scope :destacados, -> { publicados.where(destacado: true) }
  scope :recientes, -> { order(updated_at: :desc) }

  # Las listas variables del formulario (fechas, itinerario, incluye…) se guardan
  # como JSON: no tienen entidad propia fuera del viaje que las contiene.
  def fechas = super || []
  def itinerario = super || []
  def incluye = super || []
  def no_incluye = super || []
  def galeria = super || []

  def publicado? = estado == "publicado"

  def imagen_portada
    galeria[portada] || galeria.first
  end

  def precio_formateado
    monto = ActiveSupport::NumberHelper.number_to_delimited(precio.to_i, delimiter: ".")
    moneda == "USD" ? "USD #{monto}" : "Gs. #{monto}"
  end

  def duracion
    return nil if dias.blank?

    partes = [ "#{dias} día#{'s' if dias.to_i != 1}" ]
    partes << "#{noches} noche#{'s' if noches.to_i != 1}" if noches.present? && noches.to_i.positive?
    partes.join(" · ")
  end
end
