cask "morse@beta" do
  version "0.4.1-beta.507"
  sha256 "1248a9b7f4c00e19c670d0862fae84f5d5769b1dde9927e73682401ea86af65f"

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
