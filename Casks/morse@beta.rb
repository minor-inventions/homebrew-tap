cask "morse@beta" do
  version "0.4.1-beta.522"
  sha256 "ab8dd782786d9d92c4ee1065db1df89b5d04e88781fb7e5022b5b9a98663c9e2"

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
