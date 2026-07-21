# frozen_string_literal: true

module Admin
  module Ui
    # Switch que postea el cambio al servidor (no hay estado de cliente que mantener).
    class ToggleComponent < ViewComponent::Base
      def initialize(checked:, label:, href:, method: :patch)
        @checked = checked
        @label = label
        @href = href
        @method = method
      end

      private

      attr_reader :label, :href, :method

      def checked? = @checked

      def track_classes
        base = "relative inline-flex items-center h-6 w-11 rounded-full shrink-0 transition-colors duration-200"
        "#{base} #{checked? ? 'bg-[var(--brand-forest)]' : 'bg-slate-300'}"
      end

      def knob_classes
        base = "inline-block h-[18px] w-[18px] transform rounded-full bg-white shadow transition-transform duration-200"
        "#{base} #{checked? ? 'translate-x-[22px]' : 'translate-x-[4px]'}"
      end
    end
  end
end
