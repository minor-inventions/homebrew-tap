cask "morse@beta" do
  version "0.4.0-beta.411"
  sha256 "0edd9cfd506228219df2e472e190479db28e04f5053d31f82048c90cfa1d4ebd"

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
