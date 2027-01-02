cask "morse@beta" do
  version "0.4.1-beta.716"
  sha256 "2187d91b44e0b0ea93f3cbfca7796b3a52a964232740638347cd6555bede36c1"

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
