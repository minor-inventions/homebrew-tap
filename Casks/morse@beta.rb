cask "morse@beta" do
  version "0.4.1-beta.617"
  sha256 "b3c7dcb748ad67bf67da6baff677a2daafba397e405d0326a998d585c40c473b"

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
