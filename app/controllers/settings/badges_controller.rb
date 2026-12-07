class Settings::BadgesController < Settings::BaseController
  private

  def page_props
    {
      badge_themes: GithubReadmeStats.themes,
      badges: badges_props,
      allow_public_stats_lookup: @user.allow_public_stats_lookup
    }
  end

  def badges_props
    work_time_stats_base_url = "#{request.base_url}/api/v1/badge/#{badge_user_id}/"
    work_time_stats_url = (project_list.first.present? ? "#{work_time_stats_base_url}#{project_list.first[:repo_path]}" : nil)

    {
      general_badge_url: GithubReadmeStats.new(@user.id, "darcula", api_domain: request.host_with_port).generate_badge_url,
      project_badge_url: work_time_stats_url,
      project_badge_base_url: work_time_stats_base_url,
      projects: project_list
    }
  end

  def project_list
    @project_list ||= @user.project_repo_mappings.includes(:repository).distinct.map do |mapping|
      { display_name: mapping.project_name,
        repo_path: mapping.repository&.full_path || mapping.project_name }
    end
  end

  def badge_user_id = @user.username.presence || @user.id.to_s
end
