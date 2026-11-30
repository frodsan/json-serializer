# Changelog

## 2.0.0 (2026-11-30)

### Breaking changes

- Requires Ruby 3.3 or later, the oldest Ruby that is not end of life.
- Attributes read from the object with `public_send`. A private method listed as an attribute raises `NoMethodError` instead of ending up in the JSON.
- Only objects that respond to `to_ary`, like arrays and ActiveRecord relations, serialize as lists. Structs and hashes serialize as objects.
- `JsonSerializer::Utils` is removed.

### Fixes

- Structs serialize as objects instead of raising `NoMethodError`. This is the bug from [#2](https://github.com/frodsan/json-serializer/issues/2), which 1.0.0 did not fix.
- Serializers nest inside other JSON, like `{ data: UserSerializer.new(user) }.to_json`.
- A subclass can change the serializer of an inherited attribute.
- An attribute named like an `Object` method, such as `hash`, reads from the object.
- `nil` inside an array serializes as `null`.
