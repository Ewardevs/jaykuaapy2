# frozen_string_literal: true

module Admin
  module Ui
    class IconButtonComponent < ViewComponent::Base
      TONES = {
        default: "text-mute hover:bg-slate-100 hover:text-ink",
        danger: "text-mute hover:bg-red-50 hover:text-red-600"
      }.freeze

      def initialize(icon:, label:, href: nil, tone: :default, method: nil, **html_options)
        @icon = icon
        @label = label
        @href = href
        @tone = tone.to_sym
        @method = method
        @html_options = html_options
      end

      def call
        if @href
          link_to(@href, **base_options.merge(link_extras)) { icon }
        else
          tag.button(icon, type: "button", **base_options)
        end
      end

      private

      def icon = render(Admin::IconComponent.new(name: @icon, size: 16))

      def base_options
        @html_options.merge(
          "aria-label": @label, title: @label,
          class: "grid place-items-center w-8 h-8 rounded-lg transition-colors #{TONES.fetch(@tone)}"
        )
      end

      def link_extras
        return {} unless @method

        { data: (@html_options[:data] || {}).merge(turbo_method: @method) }
      end
    end
  end
end
