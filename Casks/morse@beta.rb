cask "morse@beta" do
  version "0.4.1-beta.599"
  sha256 "c2e6dc6639ae242b2f8a1b2c1c854625a5a9cd35213f5a4829f70d12920c4668"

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
