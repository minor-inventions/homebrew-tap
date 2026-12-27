cask "morse@beta" do
  version "0.4.1-beta.500"
  sha256 "a79195f0cf3360f8161135e0f5a4bb951475192b54873caf0f75d8673836fc01"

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
