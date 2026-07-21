# frozen_string_literal: true

module Admin
  module Ui
    class EmptyStateComponent < ViewComponent::Base
      renders_one :action

      def initialize(title:, text:, icon: :search)
        @title = title
        @text = text
        @icon = icon
      end

      private

      attr_reader :title, :text, :icon
    end
  end
end
