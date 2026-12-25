cask "morse@beta" do
  version "0.4.1-beta.476"
  sha256 "95a35b6e8082579ca40d2a0738346dff10eed83e248583231290180569d08e8d"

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
