cask "morse@beta" do
  version "0.4.1-beta.628"
  sha256 "ea66cd99eca1311267759a599e9c76431c3cff37d8cc07b55dba44439897936c"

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
