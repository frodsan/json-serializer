# frozen_string_literal: true

require_relative "helper"

class PostSerializer < JsonSerializer
  attribute :id
  attribute :title
  attribute :slug

  def slug
    "#{ object.id }-#{ object.title }"
  end
end

class ParentSerializer < JsonSerializer
  attribute :parent
end

class ChildSerializer < ParentSerializer
  attribute :child
end

class UserSerializer < JsonSerializer
  attribute :id
  attribute :fullname

  def fullname
    object.name + " " + object.lastname
  end
end

Point = Struct.new(:x, :y)

class PointSerializer < JsonSerializer
  attribute :x
  attribute :y
end

class HashSerializer < JsonSerializer
  attribute :hash
end

class Account
  def hash
    "account hash"
  end

  private

  def token
    "secret"
  end
end

class TokenSerializer < JsonSerializer
  attribute :token
end

class AttributeTest < Minitest::Test
  def test_converts_defined_attributes_into_json
    post = Post.new(id: 1, title: "tsunami")

    result = {
      id: 1,
      title: "tsunami",
      slug: "1-tsunami"
    }.to_json

    assert_equal result, PostSerializer.new(post).to_json
  end

  def test_serializes_array
    users = [
      User.new(id: 1, name: "sonny", lastname: "moore"),
      User.new(id: 2, name: "anton", lastname: "zaslavski")
    ]

    result = [
      { id: 1, fullname: "sonny moore" },
      { id: 2, fullname: "anton zaslavski" }
    ].to_json

    assert_equal result, UserSerializer.new(users).to_json
  end

  def test_inheritance
    parent = ParentSerializer.attributes
    child = ChildSerializer.attributes

    assert_equal(parent.merge(child: nil), child)
  end
  
  def test_serializes_struct_as_object
    assert_equal({ x: 1, y: 2 }.to_json, PointSerializer.new(Point.new(1, 2)).to_json)
  end
  
  def test_reads_attribute_named_like_an_object_method_from_the_object
    assert_equal({ hash: "account hash" }.to_json, HashSerializer.new(Account.new).to_json)
  end
  
  def test_does_not_serialize_private_methods
    assert_raises(NoMethodError) { TokenSerializer.new(Account.new).to_json }
  end
  
  def test_serializes_inside_another_object
    post = Post.new(id: 1, title: "tsunami")
  
    result = { data: { id: 1, title: "tsunami", slug: "1-tsunami" } }.to_json
  
    assert_equal result, { data: PostSerializer.new(post) }.to_json
  end
end
