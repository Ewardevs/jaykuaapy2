# frozen_string_literal: true

module Admin
  module Ui
    class BadgeComponent < ViewComponent::Base
      TONES = {
        slate: "bg-slate-100 text-slate-600",
        green: "bg-[color-mix(in_srgb,var(--brand-leaf)_18%,white)] text-[color:var(--brand-forest)]",
        gold: "bg-[color-mix(in_srgb,var(--brand-yellow)_25%,white)] text-[#8a6a00]",
        red: "bg-red-50 text-red-600",
        teal: "bg-[color-mix(in_srgb,var(--accent)_14%,white)] text-accent"
      }.freeze

      def initialize(label:, tone: :slate)
        @label = label
        @tone = tone.to_sym
      end

      def call
        tag.span(@label,
                 class: "inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full " \
                        "text-[12.5px] font-semibold whitespace-nowrap #{TONES.fetch(@tone)}")
      end
    end
  end
end
