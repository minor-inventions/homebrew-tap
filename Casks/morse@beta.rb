cask "morse@beta" do
  version "0.4.1-beta.691"
  sha256 "8b731cdd5a5c63d516c391ae39857f2542d9844274035e904b49078d899b2837"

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
