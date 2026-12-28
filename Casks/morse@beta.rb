cask "morse@beta" do
  version "0.4.1-beta.620"
  sha256 "19df262d7d13edb9caf879bd4d0f25a3cf13e0e1e8af89ff820e3c368124b795"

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
