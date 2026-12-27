cask "morse@beta" do
  version "0.4.1-beta.493"
  sha256 "031bc478edf7ad65204c7b9e3b25843b3e1add666e45bd0cfc3b3b05a12972f3"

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
