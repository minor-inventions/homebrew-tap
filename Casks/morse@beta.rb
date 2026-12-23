cask "morse@beta" do
  version "0.4.1-beta.448"
  sha256 "f9b9f95009b2325836ea92b9fe311c7356a8e4270abc1b006426b91274926282"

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
