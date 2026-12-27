cask "morse@beta" do
  version "0.4.1-beta.542"
  sha256 "ee2daf64b6fba0b5b3290e969670322bcab0d8ee11ca48a359c567ecee7649df"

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
