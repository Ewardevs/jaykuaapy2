# frozen_string_literal: true

module Admin
  module Ui
    class FieldComponent < ViewComponent::Base
      INPUT_CLASSES = "w-full px-3.5 py-2.5 rounded-xl border border-slate-200 bg-white text-[14px] " \
                      "text-ink placeholder:text-slate-400 focus:outline-none focus:border-[var(--accent)] " \
                      "focus:ring-4 focus:ring-[color-mix(in_srgb,var(--accent)_14%,transparent)] transition"

      renders_one :input

      def initialize(label:, hint: nil, required: false, classes: nil)
        @label = label
        @hint = hint
        @required = required
        @classes = classes
      end

      private

      attr_reader :label, :hint, :classes

      def required? = @required
    end
  end
end
