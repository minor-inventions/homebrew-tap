cask "morse@beta" do
  version "0.4.1-beta.450"
  sha256 "61302c8634079b0af406663630b012e83fdc37564f03d7a4126de2f096e908aa"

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
