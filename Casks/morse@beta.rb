cask "morse@beta" do
  version "0.4.0-beta.424"
  sha256 "b4beaf92cbb3e00d9a2c7e104ebb25657e95495320f3ab5a389d7681249efa6a"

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
