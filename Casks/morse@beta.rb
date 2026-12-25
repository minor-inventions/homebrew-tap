cask "morse@beta" do
  version "0.4.1-beta.482"
  sha256 "f6b7d067316a379524509ff939cdbc8d5cecbdcf48ddbab14c644e9b5d5b9160"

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
