class Inquiry < ApplicationRecord
  ESTADOS = %w[nuevo atendido].freeze

  validates :nombre, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :mensaje, presence: true, length: { minimum: 10 }
  validates :estado, inclusion: { in: ESTADOS }

  scope :nuevas, -> { where(estado: "nuevo") }
  scope :recientes, -> { order(created_at: :desc) }

  def nuevo? = estado == "nuevo"
end
