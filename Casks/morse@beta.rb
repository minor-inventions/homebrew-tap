cask "morse@beta" do
  version "0.4.1-beta.477"
  sha256 "67b6c66e47e4c520a21d9f538a54effa48e693782f566eeb4b8086d129a273ff"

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
