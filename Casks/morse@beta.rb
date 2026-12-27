cask "morse@beta" do
  version "0.4.1-beta.497"
  sha256 "71bd1bc6761a96eed2bd0d47b845d1bd6fbaed7ccbf53e1f6a251371323c32dd"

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
