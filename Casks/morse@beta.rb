cask "morse@beta" do
  version "0.4.0-beta.431"
  sha256 "08f309bf3803e8a8b587605675c03ccd0fdd7bbf454e9ec661fe534fc3e8b590"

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
