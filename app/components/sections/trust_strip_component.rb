# frozen_string_literal: true

module Sections
  class TrustStripComponent < ApplicationComponent
    ITEMS = [
      { icon: :bus,    label: "Viajamos en bus", value: "Súper cómodo" },
      { icon: :info,   label: "Agencia",         value: "Habilitada por SENATUR" },
      { icon: :shield, label: "Incluye",         value: "Seguro de viaje" },
      { icon: :pin,    label: "Salidas desde",   value: "Multiplaza · Asunción" }
    ].freeze
  end
end
