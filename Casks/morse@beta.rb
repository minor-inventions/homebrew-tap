cask "morse@beta" do
  version "0.4.1-beta.486"
  sha256 "64d09a1f527c5a712924dff2951f36001cb5a9d9ba821148a499b9bbe3f86c39"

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
