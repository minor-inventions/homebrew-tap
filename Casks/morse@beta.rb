cask "morse@beta" do
  version "0.4.1-beta.515"
  sha256 "1c6d340ac22f9f8622b3aa5ef1186cf57418fa8a1fe7a3a41ebb751d1edc8361"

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
