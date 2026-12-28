cask "morse@beta" do
  version "0.4.1-beta.632"
  sha256 "79618d2eb5fa8eb31a4184983d0014a4203f15c720480a1fa5798701fae4d99d"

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
