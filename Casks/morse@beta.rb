cask "morse@beta" do
  version "0.4.1-beta.467"
  sha256 "662c37d6d87b545e079683ddc89f3b5a50bacbae31b5917e2bbdb81da7d1f43f"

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
