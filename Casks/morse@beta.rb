cask "morse@beta" do
  version "0.4.0-beta.435"
  sha256 "2ddb608ed496d94c5e230e49314b9af936acc0668192ca4131b0d3d684c29dbb"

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
