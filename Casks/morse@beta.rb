cask "morse@beta" do
  version "0.4.0-beta.426"
  sha256 "9b1b560d31ac2167c80fd2e61dbb358ae8e3e20d78ef02cf1f50e685ef493a4b"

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
