cask "morse@beta" do
  version "0.4.1-beta.572"
  sha256 "28b9e62a61f7e14d7e6a46e79c556f61fa2e8b855a89f686da649be6bad14890"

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
