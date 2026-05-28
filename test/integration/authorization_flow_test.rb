require "test_helper"

class AuthorizationFlowTest < ActionDispatch::IntegrationTest
  test "owner only sees their own pets and cannot open another owner's pet" do
    sign_in users(:owner_user)

    get pets_path

    assert_response :success
    assert_includes response.body, pets(:one).name
    assert_not_includes response.body, pets(:two).name

    get pet_path(pets(:two))

    assert_redirected_to root_path
    follow_redirect!
    assert_includes response.body, "You are not authorized to perform this action."
  end

  test "owner cannot forge owner_id when creating a pet" do
    sign_in users(:owner_user)

    assert_difference("Pet.count", 1) do
      post pets_path, params: {
        pet: {
          name: "Buddy",
          species: "dog",
          breed: "Mixed",
          weight: 7.5,
          date_of_birth: Date.new(2021, 1, 1),
          owner_id: owners(:two).id
        }
      }
    end

    assert_equal owners(:one), Pet.order(:id).last.owner
  end

  test "owner appointment creation uses the scoped pet selection" do
    sign_in users(:owner_user)

    assert_difference("Appointment.count", 1) do
      post appointments_path, params: {
        pet_id: pets(:one).id,
        appointment: {
          pet_id: pets(:two).id,
          vet_id: vets(:one).id,
          date: 1.day.from_now,
          reason: "Scoped creation check",
          status: "scheduled"
        }
      }
    end

    assert_equal pets(:one), Appointment.order(:id).last.pet
  end

  test "vet only sees their own appointments and cannot edit another vet record" do
    sign_in users(:vet_user)

    get appointments_path

    assert_response :success
    assert_includes response.body, appointments(:one).reason
    assert_not_includes response.body, appointments(:two).reason

    get edit_vet_path(vets(:two))

    assert_redirected_to root_path
  end
end
