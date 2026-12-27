cask "morse@beta" do
  version "0.4.1-beta.514"
  sha256 "bb4eefb5efbc67efd6b82db38a56d8234556fa33a0d64aa4401bae58c77812d9"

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
