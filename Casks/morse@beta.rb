cask "morse@beta" do
  version "0.4.1-beta.706"
  sha256 "a76f84084b3855e5570353b73ebcffd35c4b3a83b69b429d4da472f805efaedb"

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
