cask "morse@beta" do
  version "0.4.1-beta.642"
  sha256 "8fb5608102c28dfa2142ae5d064df3cc4bef91b5070c77fa759954bdbea38c48"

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
