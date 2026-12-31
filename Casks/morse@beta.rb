cask "morse@beta" do
  version "0.4.1-beta.692"
  sha256 "28eae204a194090f2ac74e7d0eb36bb4ce3180daac53464dfcb2278cf237e8f5"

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
