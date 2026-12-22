cask "morse@beta" do
  version "0.4.0-beta.409"
  sha256 "5e9943a0892445757fdf06f3adfa65846ea23b5dc3b3a95e1447222174c4627e"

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
