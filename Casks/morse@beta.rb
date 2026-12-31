cask "morse@beta" do
  version "0.4.1-beta.690"
  sha256 "ee5be3828afb9cda0502a15cfc9d0d30be48adb12f4f810f3235bb2f300485d3"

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
