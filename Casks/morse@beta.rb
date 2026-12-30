cask "morse@beta" do
  version "0.4.1-beta.670"
  sha256 "bf96092eca2ea3003898e23f8d12f86101f2d9497a3a47d022d411f8afc54339"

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
