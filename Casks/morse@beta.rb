cask "morse@beta" do
  version "0.4.1-beta.475"
  sha256 "36be823a4b2b0c48cd56d0580f068c5fa8bb2a9314f89728cdc4dbfcd04f6a57"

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
