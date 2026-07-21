# frozen_string_literal: true

module Forms
  # Formulario de presupuesto. Postea a InquiriesController y queda visible
  # en el panel; la validación de cliente sólo evita viajes de ida y vuelta.
  class ContactFormComponent < ApplicationComponent
    FIELD_CLASSES = "field w-full px-4 py-3 rounded-2xl border border-slate-200 bg-slate-50 text-[15px]"

    FIELDS = [
      { name: :nombre, label: "Nombre completo", type: :text_field, autocomplete: "name",
        placeholder: "Tu nombre", span: true, error: "Por favor ingresá tu nombre." },
      { name: :email, label: "Email", type: :email_field, autocomplete: "email",
        placeholder: "tu@email.com", error: "Ingresá un email válido." },
      { name: :telefono, label: "Teléfono", type: :telephone_field, autocomplete: "tel",
        placeholder: "+595 9xx xxx xxx", error: "Ingresá un teléfono válido." }
    ].freeze

    def initialize(inquiry:, trips: [])
      @inquiry = inquiry
      @trips = trips
    end

    private

    attr_reader :inquiry, :trips

    def enviado? = params[:enviado].present?

    def opciones_destino
      (trips.map(&:titulo) + Category.ordenadas.pluck(:nombre)).uniq.presence || [ "Otro / a medida" ]
    end
  end
end
