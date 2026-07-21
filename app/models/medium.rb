class Medium < ApplicationRecord
  validates :url, presence: true

  scope :recientes, -> { order(created_at: :desc) }

  # Cuántas veces aparece la imagen en galerías de viajes, bloques o categorías.
  def usos
    @usos ||= Trip.where("galeria LIKE ?", "%#{url}%").count +
              HomeBlock.where(imagen: url).count +
              Category.where(imagen: url).count
  end

  def formato
    File.extname(nombre.to_s).delete(".").presence || "—"
  end

  def dimensiones
    w.to_i.positive? ? "#{w}×#{h}" : "—"
  end
end
