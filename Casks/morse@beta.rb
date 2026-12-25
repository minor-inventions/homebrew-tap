cask "morse@beta" do
  version "0.4.1-beta.479"
  sha256 "5d79136bba5aa7959b1db44eac84823d6c743e35c7e4ed1dd2e8fd31cc302091"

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
