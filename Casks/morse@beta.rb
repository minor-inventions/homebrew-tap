cask "morse@beta" do
  version "0.4.1-beta.513"
  sha256 "c76770f21f362f2e0be9bc4dea0996e75801782b74f55d3b6ae05025fb635ea8"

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
