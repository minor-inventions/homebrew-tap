cask "morse@beta" do
  version "0.4.1-beta.498"
  sha256 "54cf2ccab612af12240fb2779b17fadba27dcae2659d65a644e15057e4904e11"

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
