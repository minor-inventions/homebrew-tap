cask "morse@beta" do
  version "0.4.1-beta.674"
  sha256 "719ae42cd74c888cdc4725c65c4ffae2fe40cde08f209001b15502d61582e6dc"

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
