cask "morse@beta" do
  version "0.4.1-beta.647"
  sha256 "165e59f64a4d99b7968b8dedcd41ca14bb638c15dcdd1781213058f37e6d6dca"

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
