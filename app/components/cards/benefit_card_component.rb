# frozen_string_literal: true

module Cards
  class BenefitCardComponent < ApplicationComponent
    def initialize(icon:, title:, description:, delay: nil)
      @icon = icon
      @title = title
      @description = description
      @delay = delay
    end

    private

    attr_reader :icon, :title, :description, :delay
  end
end
