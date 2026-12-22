cask "morse@beta" do
  version "0.4.0-beta.416"
  sha256 "eaa35a3f156533da011822e1057274cdea513f483c6543bc4d00d36d5d242cec"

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
