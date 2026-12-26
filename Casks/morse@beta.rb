cask "morse@beta" do
  version "0.4.1-beta.489"
  sha256 "355ad7ba5686cbb1c348152c530c2cf13b34a651b5d5fcd20c5e615ba306f562"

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
