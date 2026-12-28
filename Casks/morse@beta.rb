cask "morse@beta" do
  version "0.4.1-beta.597"
  sha256 "e38c305d35ab864fd4ce71730e78c64e9b4e064cc663de3edb47f361f79d3f21"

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
