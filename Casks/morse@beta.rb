cask "morse@beta" do
  version "0.4.1-beta.715"
  sha256 "14ac2a73754c5c451fd34d4c5a4532b33c1c50252661a2982d1e58059e020646"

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
