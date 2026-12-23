cask "morse@beta" do
  version "0.4.1-beta.452"
  sha256 "c93e5b5c7d9d58b9c292be29d18fa41cfb2ec65f91b6dfb32b18dd4e8d7b5c89"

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
