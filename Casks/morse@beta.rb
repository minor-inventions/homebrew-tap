cask "morse@beta" do
  version "0.4.1-beta.682"
  sha256 "df47cc52ab6f386aca09997f4ec68bbc9c3fe53eff3065f38cecae8774cec4b5"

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
