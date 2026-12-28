cask "morse@beta" do
  version "0.4.1-beta.574"
  sha256 "14405b829a71eee7bdb50faaeb30759a8b5585c8f50da02c40f4f115e66d782a"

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
