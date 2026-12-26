cask "morse@beta" do
  version "0.4.1-beta.490"
  sha256 "9cadbcb38db2130eb1358dbecdf5e7c75993f27632c59b05cf664c8b99255a48"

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
