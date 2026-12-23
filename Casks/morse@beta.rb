cask "morse@beta" do
  version "0.4.0-beta.437"
  sha256 "237bc98b9a10d36557b70f4d0c7f78bf3aa3780fdd1f196712b51ce5ddca65e4"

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
