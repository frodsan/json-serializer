# frozen_string_literal: true

require "json"

class JsonSerializer
  def self.inherited(subclass)
    subclass.attributes.merge!(attributes)
  end

  def self.attribute(name, serializer = nil)
    attributes[name] = serializer
  end

  def self.attributes
    @attributes ||= {}
  end

  attr_reader :object

  def initialize(object)
    @object = object
  end

  def to_json(*args, root: nil)
    result = decorate
    result = { root => result } if root

    result.to_json(*args)
  end

  def decorate
    return nil unless object

    object.respond_to?(:to_ary) ? to_array : to_hash
  end

  protected

  def to_array
    object.to_ary.map { |o| self.class.new(o).decorate }
  end

  def to_hash
    self.class.attributes.each_with_object({}) do |(name, serializer), hash|
      res = serializer_method?(name) ? send(name) : object.public_send(name)
      res = serializer_class(serializer).new(res).decorate if serializer

      hash[name] = res
    end
  end

  private

  def serializer_method?(name)
    self.class.method_defined?(name) && !JsonSerializer.method_defined?(name)
  end

  def serializer_class(serializer)
    serializer.is_a?(Class) ? serializer : self.class.const_get(serializer)
  end
end
