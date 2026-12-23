cask "morse@beta" do
  version "0.4.1-beta.445"
  sha256 "3d085071adbde118d0a82ebc3a27f9098806a255fbf771d8a9b64c8cb89e446f"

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
