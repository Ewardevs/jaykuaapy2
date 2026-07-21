# frozen_string_literal: true

module Sections
  class PackagesComponent < ApplicationComponent
    def initialize(block:, trips:)
      @block = block
      @trips = trips
    end

    private

    attr_reader :block, :trips

    def titulo = block.titulo.presence || "Salidas listas para reservar"
    def lead = block.texto.presence
  end
end
