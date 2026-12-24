cask "morse@beta" do
  version "0.4.1-beta.470"
  sha256 "98f52331a17a3830191b00639aaf008a549c6050d0c7fb69626b822eeb688701"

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
