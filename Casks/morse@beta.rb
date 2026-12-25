cask "morse@beta" do
  version "0.4.1-beta.484"
  sha256 "675d57f5047b995d42db1a187de56ca1fc2111ae782a47f1ac921144e49fa5d6"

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
