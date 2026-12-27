cask "morse@beta" do
  version "0.4.1-beta.521"
  sha256 "71af03325025ee018353c5b02560a7a370e152a6d344ab81d770701a9a0daefa"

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
