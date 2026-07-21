# frozen_string_literal: true

module Admin
  module Ui
    class ButtonComponent < ViewComponent::Base
      SIZES = { sm: "px-3 py-1.5 text-[13px]", md: "px-4 py-2.5 text-[14px]", lg: "px-5 py-3 text-[15px]" }.freeze

      VARIANTS = {
        primary: "bg-[var(--brand-forest)] text-white hover:bg-[color-mix(in_srgb,var(--brand-forest)_85%,black)] shadow-sm",
        secondary: "bg-white text-ink border border-slate-200 hover:border-slate-300 hover:bg-slate-50",
        ghost: "bg-transparent text-mute hover:bg-slate-100 hover:text-ink",
        danger: "bg-white text-red-600 border border-red-200 hover:bg-red-50",
        danger_filled: "bg-red-600 text-white hover:bg-red-700"
      }.freeze

      def initialize(label: nil, href: nil, variant: :primary, size: :md, icon: nil, method: nil,
                     classes: nil, **html_options)
        @label = label
        @href = href
        @variant = variant.to_sym
        @size = size.to_sym
        @icon = icon
        @method = method
        @classes = classes
        @html_options = html_options
      end

      def call
        if @href
          link_to(@href, **link_options) { body }
        else
          tag.button(body, **@html_options, class: css_classes)
        end
      end

      private

      def body
        safe_join([ (render(Admin::IconComponent.new(name: @icon, size: 16, stroke_width: 2)) if @icon), @label ].compact)
      end

      def css_classes
        [ "font-display font-semibold rounded-xl inline-flex items-center justify-center gap-2",
          "transition-colors duration-150 disabled:opacity-40 disabled:pointer-events-none",
          SIZES.fetch(@size), VARIANTS.fetch(@variant), @classes ].compact.join(" ")
      end

      def link_options
        opts = @html_options.merge(class: css_classes)
        opts[:data] = (opts[:data] || {}).merge(turbo_method: @method) if @method
        opts
      end
    end
  end
end
