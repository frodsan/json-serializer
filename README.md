# json-serializer [![CI](https://github.com/frodsan/json-serializer/actions/workflows/ci.yml/badge.svg)](https://github.com/frodsan/json-serializer/actions/workflows/ci.yml)

A Ruby JSON serializer in under [50 lines of code](lib/json_serializer.rb).

## Usage

```ruby
require "json_serializer"

class UserSerializer < JsonSerializer
  attribute :id
  attribute :name
end

class PostSerializer < JsonSerializer
  attribute :id
  attribute :title
  attribute :author, :UserSerializer
  attribute :comments, :CommentSerializer

  def title
    object.title.upcase
  end
end

class CommentSerializer < JsonSerializer
  attribute :body
end

PostSerializer.new(post).to_json
# => {"id":1,"title":"HELLO","author":{"id":1,"name":"Jane"},"comments":[{"body":"Nice post"}]}

PostSerializer.new([post]).to_json(root: :posts)
# => {"posts":[{"id":1,"title":"HELLO","author":{"id":1,"name":"Jane"},"comments":[{"body":"Nice post"}]}]}
```

## What it does

- **Nested serializers**: `attribute :author, :UserSerializer` serializes the value with another serializer.
- **Arrays and enumerables**: anything that responds to `to_a` is serialized as a list.
- **Custom attributes**: a method on the serializer with the attribute name wins over the one on the object. Inside it, `object` is the object being serialized.
- **Inheritance**: a subclass gets its parent's attributes and can add its own without changing the parent.
- **Root key**: `to_json(root: :posts)` wraps the output in a `posts` key.

## Why

I wrote json-serializer to see how little Ruby code it takes to write a JSON serializer.
