cask "morse@beta" do
  version "0.4.1-beta.503"
  sha256 "f1cd3cf6764e4b286f413e60b23d95ca88d87ffa7d0d3435d480cb83b0341f47"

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
