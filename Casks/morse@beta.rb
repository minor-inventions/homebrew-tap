cask "morse@beta" do
  version "0.4.0-beta.438"
  sha256 "b3b2b5b1d3e4d4a071ad447b934e6c67ab041aafb2278fb10bad56f8308fa92a"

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
