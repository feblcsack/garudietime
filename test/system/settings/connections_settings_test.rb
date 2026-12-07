require "application_system_test_case"
require_relative "test_helpers"

class ConnectionsSettingsTest < ApplicationSystemTestCase
  include SettingsSystemTestHelpers

  setup do
    @user = create(:user, :with_email)
    sign_in_as(@user)
  end

  test "connected accounts page shows only GitHub and Google" do
    assert_settings_page(
      path: my_settings_connections_path,
      marker_text: "Google",
      card_count: 2
    )

    assert_text "GitHub"
    assert_no_text "Slack"
  end

  test "connected accounts page opens and cancels unlink github modal" do
    @user.update!(
      github_uid: "12345",
      github_username: "octocat",
      github_access_token: "github-token"
    )

    visit my_settings_connections_path
    assert_text "@octocat"

    click_on "Unlink GitHub"
    within("[role='dialog']") do
      assert_text "Unlink GitHub account?"
      click_on "Cancel"
    end

    assert_current_path my_settings_connections_path, ignore_query: true
    assert_text "@octocat"
  end
end
