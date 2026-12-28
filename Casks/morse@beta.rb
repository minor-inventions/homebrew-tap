cask "morse@beta" do
  version "0.4.1-beta.625"
  sha256 "8a17b21c763eca7b774db036dae3460701a71f4b13192c7100cc73034fe3d622"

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
