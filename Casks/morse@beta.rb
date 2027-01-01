cask "morse@beta" do
  version "0.4.1-beta.713"
  sha256 "592cba76a20852ce1f60b5f903a067a88416f8c7cef553a6210b7202b78fe4ce"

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
