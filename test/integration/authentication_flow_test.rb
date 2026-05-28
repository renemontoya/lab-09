require "test_helper"

class AuthenticationFlowTest < ActionDispatch::IntegrationTest
  test "root page is public" do
    get root_path

    assert_response :success
  end

  test "sign up route is no longer available" do
    get "/users/sign_up"

    assert_response :not_found
  end

  test "resource pages redirect anonymous users to sign in" do
    get pets_path

    assert_redirected_to new_user_session_path
  end

  test "signed in users can access protected resources" do
    sign_in users(:owner_user)

    get pets_path

    assert_response :success
  end
end
