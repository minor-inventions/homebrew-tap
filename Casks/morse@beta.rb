cask "morse@beta" do
  version "0.4.1-beta.708"
  sha256 "4a6d32ec6258f002a505d6b1c914d305d74ae6b4bb832c99fdcff5995fdbe130"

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
