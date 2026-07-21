# frozen_string_literal: true

module Admin
  module Ui
    # Pestañas. Con `param:` navegan por URL; sin él, cambian paneles vía Stimulus.
    class TabsComponent < ViewComponent::Base
      def initialize(tabs:, active:, param: nil)
        @tabs = tabs
        @active = active.to_s
        @param = param
      end

      private

      attr_reader :tabs, :param

      def active?(id) = id.to_s == @active

      def tab_classes(id)
        base = "relative px-4 py-3 text-[14px] font-semibold whitespace-nowrap transition-colors"
        "#{base} #{active?(id) ? 'text-[var(--brand-forest)]' : 'text-mute hover:text-ink'}"
      end
    end
  end
end
