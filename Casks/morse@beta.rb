cask "morse@beta" do
  version "0.4.1-beta.485"
  sha256 "53a1ada4626dda03d8f57d0b01550e9dcea5d519ab183516e180120ab1bec7f9"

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
