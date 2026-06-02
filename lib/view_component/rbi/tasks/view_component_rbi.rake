# frozen_string_literal: true

require "view_component/rbi"

namespace :view_component do
  namespace :rbi do
    desc "Generate a Sorbet RBI for one ViewComponent's slot methods (e.g. Foo::Bar::Component)"
    task :generate, [:component] => :environment do |_task, args|
      component_name = args[:component]
      raise "Pass a component class name, e.g. rake 'view_component:rbi:generate[Foo::Component]'" if component_name.blank?

      component = component_name.constantize
      generator = ViewComponent::Rbi::Generator.new(component)

      unless generator.slots?
        puts "#{component_name} has no slots — nothing to generate."
        next
      end

      path = generator.write(ViewComponent::Rbi.output_dir)
      puts "Wrote #{path}"
    end

    desc "Generate Sorbet RBIs for every ViewComponent that defines slots"
    task generate_all: :environment do
      Rails.application.eager_load!

      components = ViewComponent::Rbi.components_with_slots

      if components.empty?
        puts "No ViewComponents with slots found."
        next
      end

      components.each do |component|
        path = ViewComponent::Rbi::Generator.new(component).write(ViewComponent::Rbi.output_dir)
        puts "Wrote #{path}"
      end

      puts "Generated #{components.size} RBI #{"file".pluralize(components.size)}."
    end
  end
end
