cask "morse@beta" do
  version "0.4.1-beta.697"
  sha256 "54d991f72e963901f03de2b81e8d1f977710d2475ad0468f86ae6b9fc71eb3e6"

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
