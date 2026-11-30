# frozen_string_literal: true

require_relative "helper"

class OrganizationSerializer < JsonSerializer
  attribute :id
  attribute :name
end

class UserWithOrganizationSerializer < JsonSerializer
  attribute :id
  attribute :name
  attribute :organization, :OrganizationSerializer
end

class UserWithCustomOrganizationSerializer < JsonSerializer
  attribute :organizations, :OrganizationSerializer

  def organizations
    [Organization.new(id: 1, name: "enterprise")]
  end
end

# rubocop:disable ClassLength
class OrganizationNameSerializer < JsonSerializer
  attribute :name
end

class UserWithOrganizationNameSerializer < UserWithOrganizationSerializer
  attribute :organization, :OrganizationNameSerializer
end

class UserWithOrganizationClassSerializer < JsonSerializer
  attribute :organization, OrganizationSerializer
end

class AssociationTest < Minitest::Test
  def test_serializes_object_with_association
    user = User.new(id: 1, name: "sonny")
    user.organization = Organization.new(id: 1, name: "enterprise")

    result = {
      id: 1,
      name: "sonny",
      organization: {
        id: 1,
        name: "enterprise"
      }
    }.to_json

    assert_equal result, UserWithOrganizationSerializer.new(user).to_json
  end

  def test_serializes_object_with_a_nil_association
    user = User.new(id: 1, name: "sonny")
    user.organization = nil

    result = {
      id: 1,
      name: "sonny",
      organization: nil
    }.to_json

    assert_equal result, UserWithOrganizationSerializer.new(user).to_json
  end

  def test_serializes_array_with_association
    users = [
      User.new(
        id: 1,
        name: "sonny",
        organization: Organization.new(id: 1, name: "enterprise")
      ),
      User.new(
        id: 2,
        name: "anton",
        organization: Organization.new(id: 2, name: "evil")
      )
    ]

    result = [
      {
        id: 1,
        name: "sonny",
        organization: {
          id: 1,
          name: "enterprise"
        }
      },
      {
        id: 2,
        name: "anton",
        organization: {
          id: 2,
          name: "evil"
        }
      }
    ].to_json

    assert_equal result, UserWithOrganizationSerializer.new(users).to_json
  end

  class UserWithOrganizationsSerializer < JsonSerializer
    attribute :id
    attribute :name
    attribute :organizations, :OrganizationSerializer
  end

  def test_serializes_object_with_collection
    user = User.new(id: 1, name: "sonny")
    user.organizations = [
      Organization.new(id: 1, name: "enterprise"),
      Organization.new(id: 2, name: "evil")
    ]

    result = {
      id: 1,
      name: "sonny",
      organizations: [
        {
          id: 1,
          name: "enterprise"
        },
        {
          id: 2,
          name: "evil"
        }
      ]
    }.to_json

    assert_equal result, UserWithOrganizationsSerializer.new(user).to_json
  end

  def test_serializes_array_with_nested_collections
    users = [
      User.new(
        id: 1,
        name: "sonny",
        organizations: [
          Organization.new(id: 1, name: "enterprise"),
          Organization.new(id: 2, name: "evil")
        ]
      ),
      User.new(
        id: 2,
        name: "anton",
        organizations: [
          Organization.new(id: 3, name: "showtek")
        ]
      )
    ]

    result = [
      {
        id: 1,
        name: "sonny",
        organizations: [
          {
            id: 1,
            name: "enterprise"
          },
          {
            id: 2,
            name: "evil"
          }
        ]
      },
      {
        id: 2,
        name: "anton",
        organizations: [
          {
            id: 3,
            name: "showtek"
          }
        ]
      }
    ].to_json

    assert_equal result, UserWithOrganizationsSerializer.new(users).to_json
  end

  def test_implements_association_method_and_returns_different_result
    user = User.new

    result = { organizations: [{ id: 1, name: "enterprise" }] }.to_json

    assert_equal result, UserWithCustomOrganizationSerializer.new(user).to_json
  end
  
  def test_subclass_overrides_association_serializer
    user = User.new(id: 1, name: "sonny", organization: Organization.new(id: 1, name: "enterprise"))
  
    result = { id: 1, name: "sonny", organization: { name: "enterprise" } }.to_json
  
    assert_equal result, UserWithOrganizationNameSerializer.new(user).to_json
  end
  
  def test_accepts_serializer_class
    user = User.new(organization: Organization.new(id: 1, name: "enterprise"))
  
    result = { organization: { id: 1, name: "enterprise" } }.to_json
  
    assert_equal result, UserWithOrganizationClassSerializer.new(user).to_json
  end
  
  def test_serializes_nil_inside_array
    assert_equal [nil].to_json, OrganizationSerializer.new([nil]).to_json
  end
end
