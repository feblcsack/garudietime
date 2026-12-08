require "test_helper"

class VscodeExtensionTest < ActiveSupport::TestCase
  test "falls back to the Hackatime extension when none is configured" do
    with_env("VSCODE_EXTENSION_ID" => nil) do
      assert_equal "hackatime.hackatime-time-tracker", VscodeExtension.current.id
      assert_not VscodeExtension.current.own
    end
  end

  test "uses the configured GarudieTime extension" do
    with_env("VSCODE_EXTENSION_ID" => "garudahacks.garudietime") do
      assert_equal "garudahacks.garudietime", VscodeExtension.current.id
      assert VscodeExtension.current.own
    end
  end

  test "ignores a value that is not an extension ID" do
    with_env("VSCODE_EXTENSION_ID" => "garudietime; rm -rf ~") do
      assert_not VscodeExtension.current.own
    end
  end
end
