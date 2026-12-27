cask "morse@beta" do
  version "0.4.1-beta.494"
  sha256 "906dd2dcacfd89bd73c1c70e20543e673ecc7a48a013adfd4191be63efad7984"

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
