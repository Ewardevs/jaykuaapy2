class Category < ApplicationRecord
  has_many :trips, dependent: :nullify

  validates :nombre, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :generar_slug

  scope :ordenadas, -> { order(:orden, :nombre) }

  private

  def generar_slug
    return if slug.present?

    self.slug = nombre.to_s.parameterize
  end
end
