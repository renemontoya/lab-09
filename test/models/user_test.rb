require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "requires first and last name" do
    user = User.new(email: "test@example.com", password: "password123", password_confirmation: "password123")

    assert_not user.valid?
    assert_includes user.errors[:first_name], "can't be blank"
    assert_includes user.errors[:last_name], "can't be blank"
  end

  test "full_name joins first and last name" do
    user = users(:admin_user)

    assert_equal "Alice Admin", user.full_name
  end

  test "role enum order matches lab requirement" do
    assert_equal "owner", User.roles.key(0)
    assert_equal "vet", User.roles.key(1)
    assert_equal "admin", User.roles.key(2)
  end
end
