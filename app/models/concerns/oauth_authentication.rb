module OauthAuthentication
  extend ActiveSupport::Concern
  include ErrorReporting

  # The GitHub or Google identity could not be read, or had no verified email.
  class OauthIdentityError < StandardError; end

  class_methods do
    include ErrorReporting

    def github_authorize_url(redirect_uri, state: nil)
      URI.parse("https://github.com/login/oauth/authorize?#{{
        client_id: ENV["GITHUB_CLIENT_ID"],
        redirect_uri: redirect_uri,
        state: state || SecureRandom.hex(24),
        scope: "user:email"
      }.to_query}")
    end

    def country_code_from_ip(ip_address)
      Geocoder.search(ip_address).first&.country_code.presence&.upcase if ip_address.present?
    rescue => e
      report_error(e, message: "country geocode fail for signup IP")
      nil
    end

    def google_authorize_url(redirect_uri, state:)
      URI.parse("https://accounts.google.com/o/oauth2/v2/auth?#{{
        client_id: ENV["GOOGLE_CLIENT_ID"],
        redirect_uri:,
        response_type: "code",
        scope: "openid email profile",
        state:,
        prompt: "select_account"
      }.to_query}")
    end

    # Signs in with GitHub: the account holding the GitHub ID, else the account
    # holding its verified primary email, else a new account.
    def from_github_sign_in(code, redirect_uri, ip_address = nil)
      access_token, github_user = github_identity_from_code(code, redirect_uri)
      email = github_primary_email(access_token)
      github_uid = github_user["id"].to_s

      user = find_by(github_uid:) || user_for_verified_email(email)
      if user.nil?
        user = create_from_oauth!(email:, ip_address:, source: :github) do |u|
          assign_github_identity(u, access_token, github_user)
        end
      else
        assign_github_identity(user, access_token, github_user)
        user.save!
      end
      ScanGithubReposJob.perform_later(user.id)
      user
    end

    # Signs in with Google: the account holding the Google ID, else the account
    # holding its verified email, else a new account.
    def from_google_token(code, redirect_uri, ip_address = nil)
      token_response = HTTP.use(:raise_error).post("https://oauth2.googleapis.com/token", form: {
        client_id: ENV["GOOGLE_CLIENT_ID"], client_secret: ENV["GOOGLE_CLIENT_SECRET"],
        redirect_uri:, code:, grant_type: "authorization_code"
      })
      access_token = JSON.parse(token_response.body.to_s)["access_token"]
      raise OauthIdentityError, "Google returned no access token" if access_token.blank?

      info = JSON.parse(HTTP.use(:raise_error).auth("Bearer #{access_token}")
        .get("https://openidconnect.googleapis.com/v1/userinfo").body.to_s)
      google_uid = info["sub"].presence
      email = info["email"].presence&.downcase if info["email_verified"] == true
      raise OauthIdentityError, "Google returned no verified identity" if google_uid.nil? || email.nil?

      user = find_by(google_uid:) || user_for_verified_email(email)
      if user.nil?
        create_from_oauth!(email:, ip_address:, source: :google) do |u|
          u.google_uid = google_uid
          u.display_name_override = info["name"].to_s.truncate(User::DISPLAY_NAME_MAX_LENGTH, omission: "").presence
        end
      else
        user.update!(google_uid:) if user.google_uid.nil?
        user.email_addresses.find_or_create_by!(email:) { |address| address.source = :google }
        user
      end
    end

    def from_github_token(code, redirect_uri, current_user)
      return nil unless current_user

      access_token, user_data = github_identity_from_code(code, redirect_uri)
      assign_github_identity(current_user, access_token, user_data)
      current_user.save!
      ScanGithubReposJob.perform_later(current_user.id)
      current_user
    rescue => e
      report_error(e, message: "Error linking GitHub account: #{e.message}")
      nil
    end

    private

    # Exchanges a GitHub authorization code. Returns [access_token, /user response].
    def github_identity_from_code(code, redirect_uri)
      response = HTTP.use(:raise_error).headers(accept: "application/json").post(
        "https://github.com/login/oauth/access_token",
        form: {
          client_id: ENV["GITHUB_CLIENT_ID"],
          client_secret: ENV["GITHUB_CLIENT_SECRET"],
          code: code,
          redirect_uri: redirect_uri
        }
      )
      access_token = JSON.parse(response.body.to_s)["access_token"]
      raise OauthIdentityError, "GitHub returned no access token" if access_token.blank?

      user_data = JSON.parse(RepoHost::GithubService.get("https://api.github.com/user", token: access_token).body.to_s)
      raise OauthIdentityError, "GitHub returned no user ID" if user_data["id"].blank?

      [ access_token, user_data ]
    end

    def github_primary_email(access_token)
      emails = JSON.parse(RepoHost::GithubService.get("https://api.github.com/user/emails", token: access_token).body.to_s)
      email = Array(emails).find { |e| e["primary"] && e["verified"] }&.dig("email")
      raise OauthIdentityError, "GitHub account has no verified primary email" if email.blank?

      email.downcase
    end

    # An email kept from a deleted account does not reopen it.
    def user_for_verified_email(email)
      address = EmailAddress.find_by(email:)
      address.user unless address.nil? || address.source_preserved_for_deletion?
    end

    def create_from_oauth!(email:, ip_address:, source:)
      country_code = country_code_from_ip(ip_address)
      transaction do
        user = new(country_code:)
        yield user
        user.save!
        user.email_addresses.create!(email:, source:)
        user
      end
    end

    # Moves the GitHub identity to this account, off any other that holds it.
    def assign_github_identity(user, access_token, user_data)
      github_uid = user_data["id"].to_s

      User.where(github_uid: github_uid).where.not(id: user.id).find_each do |other|
        Rails.logger.info "Clearing GitHub link for User ##{other.id} (GitHub UID: #{github_uid}) - linking to User ##{user.id}"
        other.update!(github_access_token: nil, github_uid: nil, github_username: nil)
      end

      user.github_uid = github_uid
      user.github_username = user_data["login"].presence || user_data["name"].presence
      user.github_avatar_url = user_data["avatar_url"]
      user.github_access_token = access_token
    end
  end
end
