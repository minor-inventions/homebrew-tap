cask "morse@beta" do
  version "0.4.0-beta.408"
  sha256 "62f6de48abcaa56acede9d3b08fbd4ffae3b13abffe1ac65dadbe20f69f456b4"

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
