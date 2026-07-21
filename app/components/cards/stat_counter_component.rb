# frozen_string_literal: true

module Cards
  class StatCounterComponent < ApplicationComponent
    def initialize(target:, label:, suffix: "+", delay: nil)
      @target = target
      @label = label
      @suffix = suffix
      @delay = delay
    end

    private

    attr_reader :target, :label, :suffix, :delay
  end
end
