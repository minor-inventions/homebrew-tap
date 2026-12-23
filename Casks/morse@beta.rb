cask "morse@beta" do
  version "0.4.1-beta.459"
  sha256 "55e1551d65ea4c460eb10642b3254ee79953a89b271774ec57f1522098d17456"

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
