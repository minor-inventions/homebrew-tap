cask "morse@beta" do
  version "0.4.1-beta.496"
  sha256 "ca1d73f729cb777f9428715f488370bd7009f1e7173840afd7a9c27d8c7720e4"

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
