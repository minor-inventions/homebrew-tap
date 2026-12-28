cask "morse@beta" do
  version "0.4.1-beta.591"
  sha256 "e8d11d35ee3ee0d7f1bd28c438759fec4b4cdf6feaac2047a1456f709ab8137d"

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
