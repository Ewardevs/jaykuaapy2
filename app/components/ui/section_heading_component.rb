# frozen_string_literal: true

module Ui
  # Encabezado de seccion: eyebrow con pinceladas + titulo con highlight + bajada.
  # align: :left  -> pincelada solo a la derecha del eyebrow
  # align: :center -> pinceladas a ambos lados, todo centrado
  class SectionHeadingComponent < ApplicationComponent
    def initialize(eyebrow:, title:, highlight: nil, lead: nil, align: :left)
      @eyebrow = eyebrow
      @title = title
      @highlight = highlight
      @lead = lead
      @align = align.to_sym
    end

    private

    attr_reader :eyebrow, :title, :highlight, :lead

    def centered? = @align == :center

    def title_html
      return title if highlight.blank?

      safe_join([ title, " ", tag.span(highlight, class: "hl") ])
    end
  end
end
