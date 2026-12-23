cask "morse@beta" do
  version "0.4.1-beta.461"
  sha256 "b82cf377e032c809986ac809f92fb9b8182fa8d71aaf98a9a6473aa0bf487e46"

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
