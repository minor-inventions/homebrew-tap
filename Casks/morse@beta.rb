cask "morse@beta" do
  version "0.4.1-beta.630"
  sha256 "97472f6cb06776120496e567f59f87f92696c39705a9a3704b3c200b8d203799"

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
