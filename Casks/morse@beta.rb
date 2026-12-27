cask "morse@beta" do
  version "0.4.1-beta.499"
  sha256 "98babda8cef187e7df9c46f71780586a8149c80ffeccbe11e81c2c27b27315f6"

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
