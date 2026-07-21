# frozen_string_literal: true

module Sections
  class StatsComponent < ApplicationComponent
    STATS = [
      { target: 8500, label: "Clientes satisfechos", delay: 1 },
      { target: 45,   label: "Destinos disponibles", delay: 2 },
      { target: 1200, label: "Viajes realizados",    delay: 3 },
      { target: 8,    label: "De experiencia", suffix: " años", delay: 4 }
    ].freeze
  end
end
