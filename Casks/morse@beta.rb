cask "morse@beta" do
  version "0.4.1-beta.563"
  sha256 "d3c12798dc82b724b49502244f87f925d021732c7f39bc33bf3f4a483d643c60"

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
