cask "morse@beta" do
  version "0.4.1-beta.666"
  sha256 "6fbd6dde860a6f05c805285928347d8f091110f70253c3daafab8acdbdea15b1"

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
