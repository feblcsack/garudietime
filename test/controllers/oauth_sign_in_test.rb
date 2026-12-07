require "test_helper"
require "webmock/minitest"

class OauthSignInTest < ActionDispatch::IntegrationTest
  setup do
    WebMock.disable_net_connect!(allow_localhost: true)
  end

  # -- GitHub --

  test "GitHub sign-in creates an account from the verified primary email" do
    stub_github(id: 4242, login: "octocat", emails: [ { email: "Octo@Example.com", primary: true, verified: true } ])

    assert_difference -> { User.count }, 1 do
      github_callback
    end

    user = User.find_by!(github_uid: "4242")
    assert_redirected_to setup_path
    assert_equal user.id, session[:user_id]
    assert_equal "octocat", user.github_username
    assert_equal "github", user.email_addresses.find_by!(email: "octo@example.com").source
  end

  test "GitHub sign-in reaches the account that already holds the email" do
    user = create(:user)
    user.email_addresses.create!(email: "octo@example.com", source: :signing_in)
    stub_github(id: 4242, login: "octocat", emails: [ { email: "octo@example.com", primary: true, verified: true } ])

    assert_no_difference -> { User.count } do
      github_callback
    end

    assert_redirected_to root_path
    assert_equal user.id, session[:user_id]
    assert_equal "4242", user.reload.github_uid
  end

  test "GitHub sign-in refuses an account with no verified email" do
    stub_github(id: 4242, login: "octocat", emails: [ { email: "octo@example.com", primary: true, verified: false } ])

    assert_no_difference -> { User.count } do
      github_callback
    end

    assert_redirected_to signin_path
    assert_nil session[:user_id]
    assert_match(/GitHub sign-in failed/, flash[:alert])
  end

  test "GitHub callback with a stale state does not sign in" do
    get github_auth_path
    get "/auth/github/callback", params: { code: "code", state: "not-the-state" }

    assert_redirected_to signin_path
    assert_nil session[:user_id]
  end

  test "GitHub while signed in still links to the current account" do
    user = create(:user)
    sign_in_as(user)
    stub_github(id: 777, login: "linked", emails: [])

    assert_no_difference -> { User.count } do
      github_callback
    end

    assert_redirected_to my_settings_path
    assert_equal "777", user.reload.github_uid
  end

  # -- Google --

  test "Google sign-in creates an account from a verified email" do
    stub_google(sub: "g-1", email: "Hacker@Example.com", email_verified: true, name: "Garuda Hacker")

    assert_difference -> { User.count }, 1 do
      google_callback
    end

    user = User.find_by!(google_uid: "g-1")
    assert_redirected_to setup_path
    assert_equal user.id, session[:user_id]
    assert_equal "Garuda Hacker", user.display_name
    assert_equal "google", user.email_addresses.find_by!(email: "hacker@example.com").source
  end

  test "Google sign-in reaches an existing account by email and remembers the Google ID" do
    user = create(:user)
    user.email_addresses.create!(email: "hacker@example.com", source: :github)
    stub_google(sub: "g-1", email: "hacker@example.com", email_verified: true, name: "Garuda Hacker")

    assert_no_difference -> { User.count } do
      google_callback
    end

    assert_equal user.id, session[:user_id]
    assert_equal "g-1", user.reload.google_uid
  end

  test "Google sign-in refuses an unverified email" do
    stub_google(sub: "g-1", email: "hacker@example.com", email_verified: false, name: "x")

    assert_no_difference -> { User.count } do
      google_callback
    end

    assert_redirected_to signin_path
    assert_nil session[:user_id]
  end

  test "Google sign-in does not reopen a deleted account through its kept email" do
    deleted = create(:user)
    deleted.email_addresses.create!(email: "gone@example.com", source: :preserved_for_deletion)
    stub_google(sub: "g-2", email: "gone@example.com", email_verified: true, name: "x")

    google_callback

    assert_nil session[:user_id]
    assert_nil deleted.reload.google_uid
  end

  private

  def github_callback
    get github_auth_path
    get "/auth/github/callback", params: { code: "code", state: session[:github_oauth_state_nonce] }
  end

  def google_callback
    get google_auth_path
    assert_redirected_to %r{\Ahttps://accounts\.google\.com/o/oauth2/v2/auth}
    get "/auth/google/callback", params: { code: "code", state: session[:google_oauth_state_nonce] }
  end

  def stub_github(id:, login:, emails:)
    stub_request(:post, "https://github.com/login/oauth/access_token")
      .to_return(status: 200, body: { access_token: "gh-token" }.to_json, headers: { "Content-Type" => "application/json" })
    stub_request(:get, "https://api.github.com/user")
      .to_return(status: 200, body: { id:, login:, avatar_url: "https://example.com/a.png" }.to_json, headers: { "Content-Type" => "application/json" })
    stub_request(:get, "https://api.github.com/user/emails")
      .to_return(status: 200, body: emails.to_json, headers: { "Content-Type" => "application/json" })
  end

  def stub_google(sub:, email:, email_verified:, name:)
    stub_request(:post, "https://oauth2.googleapis.com/token")
      .to_return(status: 200, body: { access_token: "google-token" }.to_json, headers: { "Content-Type" => "application/json" })
    stub_request(:get, "https://openidconnect.googleapis.com/v1/userinfo")
      .to_return(status: 200, body: { sub:, email:, email_verified:, name: }.to_json, headers: { "Content-Type" => "application/json" })
  end
end
