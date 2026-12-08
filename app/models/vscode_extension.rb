# The VS Code extension participants are told to install. GarudieTime's own is
# used once VSCODE_EXTENSION_ID names the published one. Until then the Hackatime
# Time Tracker, which speaks the same protocol, stands in.
VscodeExtension = Data.define(:id, :name, :own) do
  def self.current
    id = ENV["VSCODE_EXTENSION_ID"].to_s.strip
    return new(id: id, name: "GarudieTime", own: true) if id.match?(/\A[\w-]+\.[\w-]+\z/)

    new(id: "hackatime.hackatime-time-tracker", name: "Hackatime Time Tracker", own: false)
  end
end
