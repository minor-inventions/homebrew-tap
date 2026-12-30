cask "morse@beta" do
  version "0.4.1-beta.678"
  sha256 "67f367184f076329737474df66dc445cfed493864d75d6705287c21e4fef320d"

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
