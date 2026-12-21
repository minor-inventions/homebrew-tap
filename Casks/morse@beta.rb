cask "morse@beta" do
  version "0.4.0-beta.404"
  sha256 "35e5f3a3aa386952d2d9d3d860109694a0733b024db64a8167e2fa969fd97b5f"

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
