cask "morse@beta" do
  version "0.4.1-beta.685"
  sha256 "3b3b5a3fac8a0d56d05251dfadafbab5014dc0a6020909775da73ca343d14f6f"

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
