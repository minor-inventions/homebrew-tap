cask "morse@beta" do
  version "0.4.1-beta.601"
  sha256 "1eb085c3976d7b22bd9f07356a218e90b0cf0d205cc6f3a8ed5027113d4df326"

  url "https://github.com/minor-inventions/morse-releases/releases/download/v#{version}/Morse.dmg"
  name "Morse Beta"
  desc "Local dictation for macOS"
  homepage "https://github.com/minor-inventions/morse-releases"

  auto_updates true
  conflicts_with cask: "morse"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Morse.app"
end
