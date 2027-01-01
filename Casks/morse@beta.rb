cask "morse@beta" do
  version "0.4.1-beta.696"
  sha256 "ea6419e71dec16953235e52dc4f39069856367659f104670e021b399b1d51c5e"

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
