# frozen_string_literal: true

module Admin
  module Layout
    class TopbarComponent < ViewComponent::Base
      def initialize(title:, pending_inquiries: 0)
        @title = title
        @pending_inquiries = pending_inquiries
      end

      private

      attr_reader :title, :pending_inquiries

      def pending? = pending_inquiries.positive?
    end
  end
end
