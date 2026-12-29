cask "morse@beta" do
  version "0.4.1-beta.646"
  sha256 "9dd0199bacb3749d4f8f55bc48696f9cb875db9341d0c7d5a37a2fb322dca811"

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
