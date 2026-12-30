cask "morse@beta" do
  version "0.4.1-beta.679"
  sha256 "7ffe94e7315f5154682f1d5cb0a6494d76853573df91298d33c5d5fbea3ac311"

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
