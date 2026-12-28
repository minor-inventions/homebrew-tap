cask "morse@beta" do
  version "0.4.1-beta.612"
  sha256 "c82f813827e878be1a60b0f8676f6295aee1a8a28c239e3bfea1ab09345b3b96"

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
