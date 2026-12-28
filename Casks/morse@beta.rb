cask "morse@beta" do
  version "0.4.1-beta.596"
  sha256 "7421c167ca2c1538694a3d66de129a85b886704ad60cc78c6c09e4dbd500b773"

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
