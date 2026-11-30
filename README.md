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

## How it works

- `attribute` stores each name, and its optional serializer, in a hash on the class. The `inherited` hook copies that hash into every subclass, so a subclass adds attributes without changing its parent.
- For each attribute, a method with the same name on the serializer wins over the one on the object. Inside it, `object` is the object being serialized.
- A serializer given as a symbol is looked up with `const_get` when the JSON is built, so `PostSerializer` can point to `CommentSerializer` before it is defined.
- Anything that responds to `to_a` is serialized as a list. `nil` stays `null`.
- Override `to_hash` and call `super` to add or remove keys.

## Why

I wrote json-serializer to see how little Ruby code it takes to write a JSON serializer.
