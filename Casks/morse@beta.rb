cask "morse@beta" do
  version "0.4.1-beta.457"
  sha256 "76c4faf8073366717afdb294ee7340fd8755e3f8b4ec9a1d894c5012d05db4b5"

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
