cask "morse@beta" do
  version "0.4.1-beta.483"
  sha256 "dc177df2d6367f7b23b67e2b71837fd4fb2d067e7c0b4a4c4b972bf4f44420d5"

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
