cask "morse@beta" do
  version "0.4.1-beta.474"
  sha256 "cdb18bfba96eddf99f69a31f7c004532581bec9c156ec6496d7cea7cd75f12e7"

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
