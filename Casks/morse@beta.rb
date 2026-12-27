cask "morse@beta" do
  version "0.4.1-beta.502"
  sha256 "401ded29f629e9ad42250f35f84ad0588accf3a4913b45e3a89aa69a883dfe8f"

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
