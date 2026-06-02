# frozen_string_literal: true

require "pathname"

require "view_component/rbi/version"
require "view_component/rbi/generator"

module ViewComponent
  # Sorbet RBI generation for ViewComponent's slot DSL.
  module Rbi
    DEFAULT_OUTPUT_DIR = "sorbet/rbi/dsl"

    class << self
      attr_writer :output_dir

      def output_dir
        @output_dir ||= defined?(::Rails) ? ::Rails.root.join(DEFAULT_OUTPUT_DIR) : Pathname(DEFAULT_OUTPUT_DIR)
      end

      def components_with_slots
        ViewComponent::Base.descendants.select do |klass|
          klass.name && klass.respond_to?(:registered_slots) && klass.registered_slots.any?
        end
      end
    end
  end
end

require "view_component/rbi/railtie" if defined?(::Rails::Railtie)
