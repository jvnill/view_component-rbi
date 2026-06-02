# frozen_string_literal: true

require_relative "lib/view_component/rbi/version"

Gem::Specification.new do |spec|
  spec.name = "view_component-rbi"
  spec.version = ViewComponent::Rbi::VERSION
  spec.authors = ["Jim Ruther Nill"]
  spec.email = ["jim.ruthernill@tanda.com.au"]

  spec.summary = "Generate Sorbet RBIs for ViewComponent slot DSL methods"
  spec.description = "Introspects a ViewComponent's renders_one/renders_many slots and writes an RBI so " \
    "`# typed: true` components can reference their own slot methods without Sorbet errors."
  spec.homepage = "https://github.com/TandaHQ/view_component-rbi"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.4"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = Dir["lib/**/*", "README.md", "LICENSE.txt", "CHANGELOG.md"]
  spec.require_paths = ["lib"]

  spec.add_dependency "activesupport", ">= 6.1"
  spec.add_dependency "view_component", ">= 3.0"

  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rake", "~> 13.0"
end
