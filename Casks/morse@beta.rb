cask "morse@beta" do
  version "0.4.0-beta.413"
  sha256 "166c33f59f4e5bcd2544b69e0f5f1178fd3284cda5b050464066ffcfa3050e03"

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
