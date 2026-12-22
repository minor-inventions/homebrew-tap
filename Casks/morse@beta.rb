cask "morse@beta" do
  version "0.4.0-beta.420"
  sha256 "756645d25db0574eff60132b001c4d6c8e6b29f1d7072e6743356449b7d57631"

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
