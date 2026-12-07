require "test_helper"

class DeletionRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = create(:user)
    sign_in_as(@user)
  end

  test "create immediately creates a request" do
    assert_difference "DeletionRequest.count", 1 do
      post create_deletion_path, params: deletion_params
    end

    assert_redirected_to deletion_path
  end

  private

  def deletion_params
    {
      deletion_request: {
        reason: "Something else",
        reason_details: "I no longer need my account"
      }
    }
  end
end
