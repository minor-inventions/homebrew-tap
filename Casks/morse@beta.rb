cask "morse@beta" do
  version "0.4.1-beta.453"
  sha256 "00a84f143438448cd6fec56433de60fce743f3f0f450bec8654a10402ce74ab9"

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
