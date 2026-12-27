cask "morse@beta" do
  version "0.4.1-beta.538"
  sha256 "e684412ba9b672d8625fd8c94c3f3cbf4910814e24fad7359247dad87f2e4aea"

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
