cask "morse@beta" do
  version "0.4.1-beta.447"
  sha256 "d4d1fd2a490ee4955894da6f372839f17bfb0e1cea83e54a6f8fa3808e39d322"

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
