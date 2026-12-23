cask "morse@beta" do
  version "0.4.1-beta.443"
  sha256 "01f8f579457ed5b9a2a2832db5da8586dcdca232553f1436a2cecbbdc3126a93"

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
