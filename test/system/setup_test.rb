require "application_system_test_case"

class SetupTest < ApplicationSystemTestCase
  setup do
    @user = create(:user, :with_email)
    sign_in_as(@user)
  end

  test "old wakatime_setup routes redirect to /setup" do
    visit "/my/wakatime_setup"
    assert_current_path "/setup"
    assert_text "Welcome to GarudieTime"
  end

  test "terminal flow shows the setup command with per-OS tabs" do
    visit setup_path

    assert_text "Welcome to GarudieTime"
    click_on "Yes, I have an editor installed"

    assert_text "Are you comfortable with pasting a setup script in your terminal, or would you like to manually install each extension?"
    click_on "Terminal (automatic)"

    # Non-Windows user agents default to a Unix shell command.
    assert_text "curl -fsSL"
    assert_text "feblcsack/garudietime-setup"
    assert_text "/api/hackatime/v1"

    click_on "Windows"
    assert_text "install.ps1"
    assert_text "type \"PowerShell\""

    click_on "macOS"
    assert_text "curl -fsSL"
    assert_text "Spotlight"

    click_on "Linux"
    assert_text "curl -fsSL"
    assert_text "Ctrl + Alt + T"

    click_on "WSL"
    assert_text "curl -fsSL"
    assert_text "type wsl"

    click_on "I'm done"
    assert_text "Fair Play Policy"
  end

  test "codespaces flow walks through the extension install" do
    visit setup_path

    click_on "No, I don't have an editor installed"
    assert_text "Are you able to install programs on your computer?"

    click_on "No, I can't download programs"
    assert_text "github.com/codespaces"

    click_on "Continue"
    assert_text "Install \"Hackatime Time Tracker\""
    assert_text "Do not use the extension's \"Hackatime Login\" button."

    click_on "Next: connect to GarudieTime"
    assert_text "feblcsack/garudietime-setup"

    click_on "I'm done"
    assert_text "Fair Play Policy"
  end

  test "a configured GarudieTime extension replaces the Hackatime one" do
    with_env("VSCODE_EXTENSION_ID" => "garudahacks.garudietime") do
      visit setup_path(step: "terminal-choice")
      click_on "VS Code extension"

      assert_link "2. Connect VS Code", href: /\Avscode:\/\/garudahacks\.garudietime\/connect\?url=.+&key=/
      assert_no_text "Hackatime Login"

      click_on "Use the setup command instead"
      assert_text "--vscode-extension=garudahacks.garudietime"
    end
  end
end
