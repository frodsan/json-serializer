# frozen_string_literal: true

require_relative "helper"

class PersonSerializer < JsonSerializer
  attribute :name
end

class RootTest < Minitest::Test
  def setup
    @person = Person.new(name: "sonny")
  end

  def test_serialized_object_includes_root
    result = { person: @person.to_h }.to_json

    assert_equal result, PersonSerializer.new(@person).to_json(root: :person)
  end

  def test_serialized_array_includes_root
    result = { people: [@person.to_h] }.to_json

    assert_equal result, PersonSerializer.new([@person]).to_json(root: :people)
  end
end
