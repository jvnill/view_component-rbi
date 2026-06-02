# frozen_string_literal: true

require "test_helper"

class SingleSlotComponent < ViewComponent::Base
  renders_one :header
end

class CollectionSlotComponent < ViewComponent::Base
  renders_many :rows
end

class PolymorphicSlotComponent < ViewComponent::Base
  renders_one :item, types: {
    icon: ->(name:) { name },
    avatar: ->(url:) { url }
  }
end

class NoSlotComponent < ViewComponent::Base
end

class GeneratorTest < Minitest::Test
  def test_slots_predicate
    assert ViewComponent::Rbi::Generator.new(SingleSlotComponent).slots?
    refute ViewComponent::Rbi::Generator.new(NoSlotComponent).slots?
  end

  def test_relative_path_mirrors_constant
    generator = ViewComponent::Rbi::Generator.new(SingleSlotComponent)

    assert_equal "single_slot_component.rbi", generator.relative_path
  end

  def test_single_slot_methods
    rbi = ViewComponent::Rbi::Generator.new(SingleSlotComponent).generate

    assert_includes rbi, "class SingleSlotComponent"
    assert_includes rbi, "sig { returns(T.nilable(::ViewComponent::Slot)) }"
    assert_includes rbi, "def header; end"
    assert_includes rbi, "def header?; end"
    assert_includes rbi, "def with_header(*args, **kwargs, &block); end"
    assert_includes rbi, "def with_header_content(content); end"
  end

  def test_collection_slot_methods
    rbi = ViewComponent::Rbi::Generator.new(CollectionSlotComponent).generate

    assert_includes rbi, "sig { returns(T::Array[::ViewComponent::Slot]) }"
    assert_includes rbi, "def rows; end"
    assert_includes rbi, "def rows?; end"
    assert_includes rbi, "def with_row(*args, **kwargs, &block); end"
    assert_includes rbi, "def with_rows(collection_args = nil, &block); end"
    assert_includes rbi, "def with_row_content(content); end"
  end

  def test_polymorphic_slot_methods
    rbi = ViewComponent::Rbi::Generator.new(PolymorphicSlotComponent).generate

    assert_includes rbi, "def item; end"
    assert_includes rbi, "def item?; end"
    assert_includes rbi, "def with_item_icon(*args, **kwargs, &block); end"
    assert_includes rbi, "def with_item_avatar(*args, **kwargs, &block); end"
    assert_includes rbi, "def with_item_icon_content(content); end"
  end
end
