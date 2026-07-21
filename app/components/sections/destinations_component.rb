# frozen_string_literal: true

module Sections
  class DestinationsComponent < ApplicationComponent
    def initialize(categories:)
      @categories = categories
    end

    private

    attr_reader :categories

    def visibles
      categories.select { |c| c.imagen.present? }
    end
  end
end
