cask "morse@beta" do
  version "0.4.1-beta.645"
  sha256 "578b75a89157bb1223cece834b08ea6174102902223722aacf6af3e9a2e4a732"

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
