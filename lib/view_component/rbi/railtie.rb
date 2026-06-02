# frozen_string_literal: true

require "rails/railtie"

module ViewComponent
  module Rbi
    # Registers the `view_component:rbi:*` rake tasks when loaded inside a Rails app.
    class Railtie < ::Rails::Railtie
      rake_tasks do
        load File.expand_path("tasks/view_component_rbi.rake", __dir__)
      end
    end
  end
end
